-- Finds Unreal Engine 5 objects, fields and functions by name through the
-- engine's reflection data, so no game offset is stored here.
--
-- The offsets below are those of the engine's own classes in 64-bit shipping
-- builds. Every table is checked before use. Results are cached for the life
-- of the Lua VM, which is replaced when the game exits.

ue = ue or {}

local T = trainer

-- Names to look up. The game's own file adds to this list.
ue.names = {
  "Class", "GameEngine", "GameInstance", "LocalPlayers",
  "Player", "PlayerController", "Controller", "Pawn",
}

local NAME_BLOCKS = 0x10
local NAME_BLOCK_SIZE = 0x20000
local MAX_NAME_BLOCKS = 0x2000

local CHUNK_ITEMS = 0x10000
local MAX_CHUNKS = 0x400
local OBJECT_SIZE = 0x28
local OBJECT_INDEX = 0x0C
local OBJECT_CLASS = 0x10
local OBJECT_NAME = 0x18
local TEMPLATE_FLAGS = 0x30 -- class defaults and archetypes

local STRUCT_SUPER = 0x40
local STRUCT_FIELDS = 0x50
local FUNCTION_CODE = 0xD8

-- Field layouts: Unreal 5.3 and later, then earlier versions.
local FIELD_LAYOUTS = {
  { next = 0x18, name = 0x20, offset = 0x44 },
  { next = 0x20, name = 0x28, offset = 0x4C },
}

-- Code that loads the address of the name pool or the object array:
-- { pattern, position of the relative address }.
local NAME_POOL_CODE = {
  { "48 8D ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? ?? ?? ?? C6 05 ?? ?? ?? ?? 01 8B", 3 },
  { "48 8D ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? ?? ?? ?? C6 05 ?? ?? ?? ?? 01 ?? 8B ?? ?? ?? 8D ?? ?? ?? C1 ?? 20", 3 },
  { "48 8D ?? ?? ?? ?? ?? EB ?? 48 8D ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? C6 05 ?? ?? ?? ?? 01", 3 },
  { "75 ?? 48 8D 0D ?? ?? ?? ?? E8 ?? ?? ?? ?? C6 05 ?? ?? ?? ?? 01 ?? ?? ?? 48 83 C4", 5 },
}
local OBJECT_ARRAY_CODE = {
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? EB ?? ?? ?? 8B ?? ?? C1 ?? 1C", 3 },
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? EB ?? ?? ?? 8B ?? ?? C1 ?? 1D", 3 },
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? EB ?? ?? ?? 8B ?? ?? C1 ?? 1E", 3 },
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? 8B ?? 08 0F BA ?? ?? 73", 3 },
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? 8B ?? 08 0F BA ?? ?? 72", 3 },
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? EB ?? 33 ?? BA 00 00 ?? ?? E8", 3 },
  { "48 8B ?? ?? ?? ?? ?? 48 8B ?? ?? 48 8D ?? ?? EB 06", 3 },
}

-- A pointer, or nil when it is null, implausible or unreadable.
local function ptr(address)
  local ok, value = pcall(T.read_pointer, address)
  if not ok or value < 0x10000 or value >= 0x0000800000000000 then return nil end
  return value
end

local function block(address, length)
  local ok, data = pcall(T.read_block, address, length)
  return ok and data or nil
end

local function u32(address)
  local ok, value = pcall(T.read_u32, address)
  return ok and value or nil
end

-- The first address used by one of the code patterns that passes the check.
local function find_global(codes, check, what)
  local seen = {}
  for _, code in ipairs(codes) do
    for _, match in ipairs(T.scan_signature_all(T.module(), code[1])) do
      local field = match + code[2]
      local target = field + 4 + T.read_i32(field)
      if not seen[target] then
        seen[target] = true
        local result = check(target)
        if result then return result end
      end
    end
  end
  error("Unreal " .. what .. " was not found; this game build is not supported")
end

-- The first name of the pool is always "None".
local function check_name_pool(address)
  local first = ptr(address + NAME_BLOCKS)
  local data = first and block(first, 6)
  if data and data:sub(3) == "None" and string.unpack("<I2", data) >> 6 == 4 then
    return address
  end
  return nil
end

-- Reads the item layout from the first objects, which store their own index.
local function check_object_array(address)
  local chunks = ptr(address)
  local first = chunks and ptr(chunks)
  if first == nil then return nil end
  for _, item in ipairs({ { 0x18, 0 }, { 0x18, 8 }, { 0x10, 0 }, { 0x20, 0 }, { 0x20, 8 } }) do
    local matches = 0
    for i = 1, 8 do
      local object = ptr(first + i * item[1] + item[2])
      if object and u32(object + OBJECT_INDEX) == i then matches = matches + 1 end
    end
    if matches >= 6 then return { chunks = chunks, stride = item[1], object = item[2] } end
  end
  return nil
end

-- Name ids by lower-case name. Unreal names ignore case.
local function find_name_ids(pool, names)
  local ids, missing = {}, {}
  for _, name in ipairs(names) do missing[name:lower()] = true end
  for index = 0, MAX_NAME_BLOCKS - 1 do
    local address = ptr(pool + NAME_BLOCKS + index * 8)
    local data = address and block(address, NAME_BLOCK_SIZE)
    if data == nil or next(missing) == nil then break end
    local lower = data:lower()
    for name in pairs(missing) do
      local start = lower:find(name, 1, true)
      while start do
        -- Each entry is a 2-byte header, holding the length, and the text.
        if start >= 3 and start % 2 == 1 then
          local header = string.unpack("<I2", data, start - 2)
          if header >> 6 == #name and header & 1 == 0 then
            ids[name] = index << 16 | (start - 3) // 2
            missing[name] = nil
            break
          end
        end
        start = lower:find(name, start + 1, true)
      end
    end
  end
  return ids
end

-- One pass over all objects: every object with a wanted name, and one live
-- object of each class.
local function build_index()
  if ue.objects then return end
  local ids = find_name_ids(find_global(NAME_POOL_CODE, check_name_pool, "name pool"), ue.names)
  local array = find_global(OBJECT_ARRAY_CODE, check_object_array, "object array")
  local wanted, objects, instances = {}, {}, {}
  for name, id in pairs(ids) do
    wanted[id] = name
    objects[name] = {}
  end
  for index = 0, MAX_CHUNKS - 1 do
    local chunk = ptr(array.chunks + index * 8)
    local items = chunk and block(chunk, CHUNK_ITEMS * array.stride)
    if items == nil then break end
    for i = 0, CHUNK_ITEMS - 1 do
      local object = string.unpack("<I8", items, i * array.stride + array.object + 1)
      local data = object ~= 0 and block(object, OBJECT_SIZE)
      if data then
        local flags, class, id, number, outer = string.unpack("<I4xxxxI8I4I4I8", data, 9)
        if flags & TEMPLATE_FLAGS == 0 and instances[class] == nil then instances[class] = object end
        local name = number == 0 and wanted[id]
        if name then
          local list = objects[name]
          list[#list + 1] = { address = object, class = class, outer = outer }
        end
      end
    end
  end
  ue.ids, ue.instances, ue.classes, ue.offsets = ids, instances, {}, {}
  ue.objects = objects
end

local function name_id(name)
  build_index()
  local id = ue.ids[name:lower()]
  if id == nil then error("Unreal name not found: " .. name) end
  return id
end

function ue.class(name)
  local class_id = name_id("Class")
  name_id(name)
  local key = name:lower()
  if ue.classes[key] then return ue.classes[key] end
  for _, object in ipairs(ue.objects[key]) do
    if u32(object.class + OBJECT_NAME) == class_id then
      ue.classes[key] = object.address
      return object.address
    end
  end
  error("Unreal class not found: " .. name)
end

local function derives_from(class, ancestor)
  for _ = 1, 64 do
    if class == nil then return false end
    if class == ancestor then return true end
    class = ptr(class + STRUCT_SUPER)
  end
  return false
end

function ue.is_a(object, class_name)
  return derives_from(ptr(object + OBJECT_CLASS), ue.class(class_name))
end

-- The live object of a class that has only one.
local function single_object(class_name)
  local wanted = ue.class(class_name)
  for class, object in pairs(ue.instances) do
    if derives_from(class, wanted) then return object end
  end
  error("Unreal object not found: " .. class_name)
end

-- Offset of a field declared by the class or by one of its parents.
function ue.offset(class_name, field_name)
  local id, owner = name_id(field_name), ue.class(class_name)
  local key = class_name .. "." .. field_name
  if ue.offsets[key] then return ue.offsets[key] end
  for _ = 1, 64 do
    if owner == nil then break end
    for _, layout in ipairs(FIELD_LAYOUTS) do
      local field = ptr(owner + STRUCT_FIELDS)
      for _ = 1, 4096 do
        if field == nil then break end
        if u32(field + layout.name) == id and u32(field + layout.name + 4) == 0 then
          local offset = u32(field + layout.offset)
          if offset and offset >= OBJECT_SIZE and offset < 0x10000 then
            ue.offsets[key] = offset
            return offset
          end
        end
        field = ptr(field + layout.next)
      end
    end
    owner = ptr(owner + STRUCT_SUPER)
  end
  error("Unreal field not found: " .. key)
end

-- Address of the field that holds the local player's controller. The player
-- object lives as long as the game runs; the controller changes with the level.
function ue.controller_slot()
  local instance = ptr(single_object("GameEngine") + ue.offset("GameEngine", "GameInstance"))
  local players = instance and ptr(instance + ue.offset("GameInstance", "LocalPlayers"))
  local player = players and ptr(players)
  if player == nil then error("Load a save first") end
  return player + ue.offset("Player", "PlayerController")
end

function ue.pawn()
  local controller = ptr(ue.controller_slot())
  local pawn = controller and ptr(controller + ue.offset("Controller", "Pawn"))
  if pawn == nil then error("Load a save first") end
  return pawn
end

-- Bytes of the function that starts at an address, from the module's table of
-- function ranges.
local function function_code(address)
  local base = T.find_module(T.module()).base
  local header = base + T.read_u32(base + 0x3C)
  local entries = base + T.read_u32(header + 0xA0)
  local low, high = 0, T.read_u32(header + 0xA4) // 12 - 1
  while low <= high do
    local middle = (low + high) // 2
    local start = base + T.read_u32(entries + middle * 12)
    if start == address then
      local stop = base + T.read_u32(entries + middle * 12 + 4)
      return T.read_block(address, math.min(stop - address, 0x2000))
    end
    if start < address then low = middle + 1 else high = middle - 1 end
  end
  error("Function range not found; this game build is not supported")
end

-- The generated wrapper that scripts call: its address and its bytes.
function ue.wrapper(class_name, function_name)
  local class = ue.class(class_name)
  name_id(function_name)
  for _, object in ipairs(ue.objects[function_name:lower()]) do
    if object.outer == class then
      local code = ptr(object.address + FUNCTION_CODE)
      local region = code and T.region_of(code)
      if region and region.executable then return code, function_code(code) end
    end
  end
  error("Unreal function not found: " .. class_name .. "." .. function_name)
end
