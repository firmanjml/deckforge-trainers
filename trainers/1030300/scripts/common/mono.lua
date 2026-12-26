-- Finds Silksong objects, fields and compiled methods by name through the
-- Mono runtime metadata, so no game offset is stored here and a normal game
-- update keeps working.
--
-- The structure offsets below belong to the 64-bit mono-2.0-bdwgc.dll that
-- ships with Unity 6000.0. Results are cached for the life of the Lua VM,
-- which is replaced when the game exits.

ss = ss or {}

local T = trainer

local MONO_MODULE = "mono-2.0-bdwgc.dll"
local GAME_IMAGE = "Assembly-CSharp"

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
local CLASS_METHODS = 0xA0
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

local VTABLE_DOMAIN = 0x10

local METHOD_CLASS = 0x08
local METHOD_NAME = 0x18

local JIT_METHOD = 0x00
local JIT_NEXT = 0x08
local JIT_CODE = 0x10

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
  if ss.image then return ss.image end
  local module = T.find_module(MONO_MODULE)
  if module == nil then error("Mono runtime is not loaded yet") end
  -- mono_assembly_foreach reads the head of the loaded assembly list.
  local code = export_address(module, "mono_assembly_foreach")
  for _, target in ipairs(T.disasm_targets(code, 0x70)) do
    local image = image_in_list(target)
    if image then
      ss.image = image
      return image
    end
  end
  error("Game assembly is not loaded yet")
end

local function find_class(wanted)
  ss.classes = ss.classes or {}
  if ss.classes[wanted] then return ss.classes[wanted] end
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
        ss.classes[wanted] = class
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
  ss.offsets = ss.offsets or {}
  local key = class .. ":" .. wanted
  if ss.offsets[key] then return ss.offsets[key] end
  local owner = class
  while owner do
    local fields = ptr(owner + CLASS_FIELDS)
    if fields then
      for i = 0, field_count(owner) - 1 do
        local field = fields + i * FIELD_SIZE
        if cstring(ptr(field + FIELD_NAME)) == wanted then
          local offset = T.read_i32(field + FIELD_OFFSET)
          if offset < 0 then error("Field has no fixed offset: " .. wanted) end
          ss.offsets[key] = offset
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

-- The class data of the Mono domain that runs the game. A class can have one
-- copy per domain, and only that domain has created its static data.
local function runtime_vtable(class)
  local info = ptr(class + CLASS_RUNTIME_INFO)
  if info == nil then return nil end
  for domain = T.read_u16(info), 0, -1 do
    local vtable = ptr(info + 8 + domain * 8)
    if vtable and T.read_u8(vtable + VTABLE_FLAGS) & VTABLE_HAS_STATICS ~= 0 then return vtable end
  end
  return nil
end

local function static_data(class)
  local vtable = runtime_vtable(class)
  return vtable and ptr(vtable + VTABLE_METHODS + T.read_i32(class + CLASS_VTABLE_SIZE) * 8)
end

-- Address of a static field.
function ss.static(class_name, field_name)
  local class = find_class(class_name)
  local offset = field_offset(class, field_name)
  local data = static_data(class)
  if data == nil then error("Class has no static data yet: " .. class_name) end
  return data + offset
end

-- First pointer in a block of fields that leads to an object of the class.
local function object_in(block, size, class)
  for offset = 0, size - 8, 8 do
    local object = ptr(block + offset)
    local vtable = object and ptr(object)
    if vtable and ptr(vtable) == class then return object end
  end
  return nil
end

-- Address of a field of the player data that belongs to the loaded save.
function ss.player_data(field_name)
  local hero_class = find_class("HeroController")
  local statics = static_data(hero_class)
  local hero = statics and object_in(statics, 0x200, hero_class)
  if hero == nil then error("Load a save first") end
  local data = object_in(hero + 0x10, 0x2000, find_class("PlayerData"))
  if data == nil then error("Load a save first") end
  return ss.field(data, field_name)
end

-- Address of a field of an object.
function ss.field(object, field_name)
  return object + field_offset(class_of(object), field_name)
end

-- Compiled code is listed in a hash table, keyed by method, inside the domain.
local function jit_table(domain, module)
  if ss.jit_table then return ss.jit_table end
  local first, last = module.base, module.base + module.size
  for offset = 0, 0x800, 8 do
    local entry = domain + offset
    local is_table = true
    for i = 0, 2 do
      local callback = ptr(entry + i * 8)
      if callback == nil or callback < first or callback >= last then
        is_table = false
        break
      end
    end
    if is_table then
      local size = T.read_i32(entry + HASH_SIZE)
      if size > 0 and size < 0x1000000 and ptr(entry + HASH_TABLE) then
        ss.jit_table = entry
        return entry
      end
    end
  end
  error("Mono compiled code table was not found")
end

local function compiled_code(domain, method)
  local entry = jit_table(domain, T.find_module(MONO_MODULE))
  local bucket = ((method & 0xFFFFFFFF) >> 3) % T.read_i32(entry + HASH_SIZE)
  local info = ptr(ptr(entry + HASH_TABLE) + bucket * 8)
  for _ = 1, 4096 do
    if info == nil then return nil end
    if ptr(info + JIT_METHOD) == method then return ptr(info + JIT_CODE) end
    info = ptr(info + JIT_NEXT)
  end
  return nil
end

-- Address of the compiled code of a method, or nil. The game compiles a method
-- the first time it runs, so the code does not exist before that.
local function find_code(class_name, method_name)
  local class = find_class(class_name)
  local vtable = runtime_vtable(class) or runtime_vtable(find_class("HeroController"))
  local domain = vtable and ptr(vtable + VTABLE_DOMAIN)
  local methods = ptr(class + CLASS_METHODS)
  if domain == nil or methods == nil then return nil end
  for i = 0, 8191 do
    local method = ptr(methods + i * 8)
    if method == nil or ptr(method + METHOD_CLASS) ~= class then break end
    if cstring(ptr(method + METHOD_NAME)) == method_name then
      local code = compiled_code(domain, method)
      if code then return code end
    end
  end
  return nil
end

function ss.method(class_name, method_name)
  local code = find_code(class_name, method_name)
  if code == nil then
    error(class_name .. "." .. method_name .. " has not run yet. Use it once in the game, then try again")
  end
  return code
end

-- Address of the static bool behind a property. The getter loads it with
-- mov rax,imm64 / movzx eax,byte ptr [rax]; if the getter was never compiled,
-- use the field that the C# compiler creates for the property.
function ss.static_flag(class_name, property)
  local code = find_code(class_name, "get_" .. property)
  if code then
    for offset = 0, 0x80 do
      local at = code + offset
      if T.read_u8(at) == 0x48 and T.read_u8(at + 1) == 0xB8
        and T.read_u8(at + 10) == 0x0F and T.read_u8(at + 11) == 0xB6 and T.read_u8(at + 12) == 0 then
        local address = ptr(at + 2)
        if address then return address end
      end
    end
  end
  return ss.static(class_name, "<" .. property .. ">k__BackingField")
end
