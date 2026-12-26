-- Finds Valheim objects and fields by name through the Mono runtime metadata,
-- so no game offset is stored here and a normal game update keeps working.
--
-- The structure offsets below belong to the 64-bit mono-2.0-bdwgc.dll that
-- ships with Unity 6000.0. Results are cached for the life of the Lua VM,
-- which is replaced when the game exits.

vh = vh or {}

local T = trainer

local MONO_MODULE = "mono-2.0-bdwgc.dll"
local GAME_IMAGE = "assembly_valheim"

local ASSEMBLY_IMAGE = 0x60
local IMAGE_NAME = 0x30
local IMAGE_CLASS_CACHE = 0x4D0
local HASH_SIZE = 0x18
local HASH_TABLE = 0x20

local CLASS_KIND = 0x1B
local CLASS_PARENT = 0x30
local CLASS_NESTED_IN = 0x38
local CLASS_NAME = 0x48
local CLASS_NAMESPACE = 0x50
local CLASS_VTABLE_SIZE = 0x5C
local CLASS_FIELDS = 0x98
local CLASS_RUNTIME_INFO = 0xD0
local CLASS_GENERIC = 0xF0
local CLASS_FIELD_COUNT = 0x100
local CLASS_NEXT = 0x108

local KIND_DEFINITION = 1
local KIND_GENERIC_DEFINITION = 2
local KIND_GENERIC_INSTANCE = 3

local FIELD_SIZE = 0x20
local FIELD_NAME = 0x08
local FIELD_OFFSET = 0x18

local VTABLE_FLAGS = 0x30
local VTABLE_METHODS = 0x48
local VTABLE_HAS_STATICS = 4

local ARRAY_DATA = 0x20

-- A pointer, or nil when it is null, implausible or unreadable.
local function ptr(address)
  local ok, value = pcall(T.read_pointer, address)
  if not ok or value < 0x10000 or value >= 0x0000800000000000 then return nil end
  return value
end

local function cstring(address)
  if address == nil then return nil end
  -- A name can end close to an unmapped page, so retry with a short read.
  for _, length in ipairs({ 128, 32, 8 }) do
    local ok, value = pcall(T.read_string, address, length)
    if ok then return value or "" end
  end
  return nil
end

local function export_address(module, wanted)
  local base = module.base
  local header = base + T.read_u32(base + 0x3C)
  local directory = base + T.read_u32(header + 0x88)
  local count = T.read_u32(directory + 0x18)
  local functions = base + T.read_u32(directory + 0x1C)
  local names = base + T.read_u32(directory + 0x20)
  local ordinals = base + T.read_u32(directory + 0x24)
  for i = 0, count - 1 do
    if cstring(base + T.read_u32(names + i * 4)) == wanted then
      local ordinal = T.read_u16(ordinals + i * 2)
      return base + T.read_u32(functions + ordinal * 4)
    end
  end
  error("Mono export not found: " .. wanted)
end

-- Walks a list of loaded assemblies and returns the image of the game assembly.
local function image_in_list(list)
  local node = ptr(list)
  for _ = 1, 1024 do
    if node == nil then return nil end
    local assembly = ptr(node)
    local image = assembly and ptr(assembly + ASSEMBLY_IMAGE)
    local name = image and cstring(ptr(image + IMAGE_NAME))
    if name == GAME_IMAGE or name == GAME_IMAGE .. ".dll" then return image end
    node = ptr(node + 8)
  end
  return nil
end

local function game_image()
  if vh.image then return vh.image end
  local module = T.find_module(MONO_MODULE)
  if module == nil then error("Mono runtime is not loaded yet") end
  -- mono_assembly_foreach reads the head of the loaded assembly list.
  local code = export_address(module, "mono_assembly_foreach")
  for _, target in ipairs(T.disasm_targets(code, 0x70)) do
    local image = image_in_list(target)
    if image then
      vh.image = image
      return image
    end
  end
  error("Valheim game assembly is not loaded yet")
end

local function find_class(wanted)
  vh.classes = vh.classes or {}
  if vh.classes[wanted] then return vh.classes[wanted] end
  local cache = game_image() + IMAGE_CLASS_CACHE
  local size = T.read_i32(cache + HASH_SIZE)
  local buckets = ptr(cache + HASH_TABLE)
  if buckets == nil or size <= 0 or size > 0x100000 then
    error("Mono class cache has an unexpected layout")
  end
  for i = 0, size - 1 do
    local class = ptr(buckets + i * 8)
    while class do
      if cstring(ptr(class + CLASS_NAME)) == wanted
        and cstring(ptr(class + CLASS_NAMESPACE)) == ""
        and ptr(class + CLASS_NESTED_IN) == nil then
        vh.classes[wanted] = class
        return class
      end
      class = ptr(class + CLASS_NEXT)
    end
  end
  error("Class is not loaded yet: " .. wanted)
end

local function field_count(class)
  local kind = T.read_u8(class + CLASS_KIND)
  if kind == KIND_GENERIC_INSTANCE then
    local generic = ptr(class + CLASS_GENERIC)
    class = generic and ptr(generic)
    if class == nil then return 0 end
  elseif kind ~= KIND_DEFINITION and kind ~= KIND_GENERIC_DEFINITION then
    return 0
  end
  return T.read_i32(class + CLASS_FIELD_COUNT)
end

-- Offset of a field declared by the class or by one of its parents.
local function field_offset(class, wanted)
  vh.offsets = vh.offsets or {}
  local key = class .. ":" .. wanted
  if vh.offsets[key] then return vh.offsets[key] end
  local owner = class
  while owner do
    local fields = ptr(owner + CLASS_FIELDS)
    if fields then
      for i = 0, field_count(owner) - 1 do
        local field = fields + i * FIELD_SIZE
        if cstring(ptr(field + FIELD_NAME)) == wanted then
          local offset = T.read_i32(field + FIELD_OFFSET)
          if offset < 0 then error("Field has no fixed offset: " .. wanted) end
          vh.offsets[key] = offset
          return offset
        end
      end
    end
    owner = ptr(owner + CLASS_PARENT)
  end
  error("Field not found: " .. wanted)
end

local function class_of(object)
  local vtable = ptr(object)
  local class = vtable and ptr(vtable)
  if class == nil then error("Object has no class") end
  return class
end

-- Address of a static field. A class can have one copy per Mono domain, and
-- only the domain that runs the game has created its static data.
function vh.static(class_name, field_name)
  local class = find_class(class_name)
  local offset = field_offset(class, field_name)
  local info = ptr(class + CLASS_RUNTIME_INFO)
  if info == nil then error("Class is not initialized yet: " .. class_name) end
  for domain = T.read_u16(info), 0, -1 do
    local vtable = ptr(info + 8 + domain * 8)
    if vtable and T.read_u8(vtable + VTABLE_FLAGS) & VTABLE_HAS_STATICS ~= 0 then
      local methods = T.read_i32(class + CLASS_VTABLE_SIZE)
      local data = ptr(vtable + VTABLE_METHODS + methods * 8)
      if data then return data + offset end
    end
  end
  error("Class has no static data yet: " .. class_name)
end

-- Address of a field of an object.
function vh.field(object, field_name)
  return object + field_offset(class_of(object), field_name)
end

function vh.player(field_name)
  local player = ptr(vh.static("Player", "m_localPlayer"))
  if player == nil then error("Load a world first") end
  return vh.field(player, field_name)
end

function vh.environment(field_name)
  local environment = ptr(vh.static("EnvMan", "s_instance"))
  if environment == nil then error("Load a world first") end
  return vh.field(environment, field_name)
end

-- Address of a field of an active status effect on the player.
function vh.status_effect(class_name, field_name)
  local effects = ptr(vh.player("m_seman"))
  local list = effects and ptr(vh.field(effects, "m_statusEffects"))
  local items = list and ptr(vh.field(list, "_items"))
  if items == nil then error("Player has no status effects yet") end
  local count = T.read_i32(vh.field(list, "_size"))
  for i = 0, math.min(count, 256) - 1 do
    local effect = ptr(items + ARRAY_DATA + i * 8)
    if effect and cstring(ptr(class_of(effect) + CLASS_NAME)) == class_name then
      return vh.field(effect, field_name)
    end
  end
  error("Status effect is not active: " .. class_name)
end
