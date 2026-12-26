-- Hooks code that only Lua can find. An Auto Assembler component supplies the
-- cave; this file writes the jump into the game and gives the cave the original
-- instructions. The component's [DISABLE] section finds the jump by the marker
-- bytes behind it and restores the code.

detour = detour or {}

local T = trainer
local PREFIX = "bmw_"
local SAVED = 16
local JUMP = 9 -- 5-byte jump and 4 marker bytes

local function symbol(name)
  local address = T.symbol(PREFIX .. name)
  if address == nil then error("Required trainer component is not active: " .. PREFIX .. name) end
  return address
end

-- Zero-based offsets in a block of bytes that match a "48 8B ??" pattern.
function detour.find(data, pattern)
  local parts = {}
  for token in pattern:gmatch("%S+") do
    if token == "??" then
      parts[#parts + 1] = "."
    else
      local char = string.char(tonumber(token, 16))
      parts[#parts + 1] = char:match("%p") and "%" .. char or char
    end
  end
  local lua_pattern = table.concat(parts)
  local found, position = {}, 1
  while true do
    local start = data:find(lua_pattern, position)
    if start == nil then return found end
    found[#found + 1] = start - 1
    position = start + 1
  end
end

-- Target of a relative call or jump, following plain jumps behind it.
function detour.target(address)
  local target = address + 5 + T.read_i32(address + 1)
  for _ = 1, 4 do
    if T.read_u8(target) ~= 0xE9 then break end
    target = target + 5 + T.read_i32(target + 1)
  end
  return target
end

local MODRM = {}
for _, opcode in ipairs({ 0x01, 0x03, 0x29, 0x2B, 0x31, 0x33, 0x39, 0x3B, 0x63, 0x84, 0x85, 0x88, 0x89, 0x8A, 0x8B, 0x8D }) do
  MODRM[opcode] = 0
end
for _, opcode in ipairs({ 0x80, 0x83, 0xC1, 0xC6 }) do MODRM[opcode] = 1 end
for _, opcode in ipairs({ 0x81, 0xC7 }) do MODRM[opcode] = 4 end

local MODRM_0F = {}
for _, opcode in ipairs({ 0x10, 0x11, 0x28, 0x29, 0x2E, 0x2F, 0x54, 0x57, 0x58, 0x59, 0x5A, 0x5C, 0x5E, 0x6F, 0x7F, 0xB6, 0xB7, 0xBE, 0xBF }) do
  MODRM_0F[opcode] = 0
end

-- Length of an instruction that can run at another address, or nil. Only the
-- kinds that appear at the start of a function are known.
local function instruction_length(code, start)
  local at, wide, narrow = start, false, false
  local byte = code:byte(at)
  while byte == 0x66 or byte == 0xF2 or byte == 0xF3 do
    narrow = narrow or byte == 0x66
    at = at + 1
    byte = code:byte(at)
  end
  if byte and byte >= 0x40 and byte <= 0x4F then
    wide = byte & 8 ~= 0
    at = at + 1
    byte = code:byte(at)
  end
  if byte == nil then return nil end
  if byte >= 0x50 and byte <= 0x5F or byte == 0x90 then return at - start + 1 end
  if byte >= 0xB8 and byte <= 0xBF then
    return not narrow and at - start + 1 + (wide and 8 or 4) or nil
  end
  local immediate
  if byte == 0x0F then
    at = at + 1
    immediate = MODRM_0F[code:byte(at)]
  else
    immediate = MODRM[byte]
  end
  local modrm, sib = code:byte(at + 1, at + 2)
  if immediate == nil or sib == nil or (narrow and immediate == 4) then return nil end
  local mode, rm = modrm >> 6, modrm & 7
  local length = at - start + 2 + immediate
  if mode == 3 then return length end
  if mode == 0 and rm == 5 then return nil end -- relative to its own address
  if rm == 4 then
    length = length + 1
    if mode == 0 and sib & 7 == 5 then length = length + 4 end
  end
  return length + (mode == 1 and 1 or mode == 2 and 4 or 0)
end

-- Bytes of whole instructions at a site that make room for the jump.
local function covered_length(code)
  local length = 0
  while length < JUMP do
    local size = instruction_length(code, length + 1)
    if size == nil then error("Unsupported code at the hook; this game build is not supported") end
    length = length + size
  end
  if length > SAVED then error("Unsupported code at the hook; this game build is not supported") end
  return length
end

function detour.installed(name)
  return T.read_u64(symbol(name .. "_resume")) ~= 0
end

-- `length` is the size of the replaced instructions when it is already known.
function detour.install(name, site, length)
  if detour.installed(name) then return end
  local entry, resume = symbol(name .. "_entry"), symbol(name .. "_resume")
  local code = T.read_block(site, SAVED)
  length = length or covered_length(code)
  local marker = T.read_bytes(symbol(name .. "_marker"), 4)
  local pattern = string.format("E9 ?? ?? ?? ?? %02X %02X %02X %02X", table.unpack(marker))
  if #T.scan_signature_all(T.module(), pattern) ~= 0 then
    error("The game code was already changed; restart the game")
  end
  local distance = entry - (site + 5)
  if distance > 0x7FFFFFFF or distance < -0x80000000 then error("Trainer memory is too far from the game code") end

  T.write_bytes(symbol(name .. "_saved"), { code:byte(1, SAVED) })
  local original = T.symbol(PREFIX .. name .. "_original")
  if original then T.write_bytes(original, { code:byte(1, length) }) end
  T.write_u64(resume, site + length)

  local jump = { 0xE9, string.pack("<i4", distance):byte(1, 4) }
  for i = 1, 4 do jump[5 + i] = marker[i] end
  for i = JUMP + 1, length do jump[i] = 0x90 end
  local ok, message = pcall(T.write_bytes, site, jump)
  if not ok then
    T.write_u64(resume, 0)
    error(message)
  end
end
