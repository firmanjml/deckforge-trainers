-- Black Myth: Wukong code lookups on top of detour.lua.

wukong = wukong or {}

local T = trainer

-- Calls that read an attribute, multiply, subtract and compare it.
local READER_CALL = "E8 ?? ?? ?? ?? F3 0F 10 ?? ?? ?? ?? ?? F3 0F 5C ?? E8 ?? ?? ?? ?? F3 0F 10 ?? ?? ?? ?? ?? ?? 0F 2F ?? 0F 86 ?? ?? 00 00"
-- The end of the function: the bounds check and the load of the value.
local READER_LOAD = "0F 86 ?? ?? 00 00 48 8D 44 88 20 F3 0F 10 00 ?? 8D ?? ?? ?? C3"
local READER_START = "55 48 8B EC"
local READER_RANGE = 0x118

local COOLDOWN = "48 8B 86 ?? ?? 00 00 ?? 8B ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 83 ?? 00 E8 ?? ?? ?? ?? F3 0F 10 4D ?? F3 0F 5C C1"

local function read_code(address, length)
  local region = T.region_of(address)
  if region == nil or not region.executable then return nil end
  local ok, code = pcall(T.read_block, address, length)
  return ok and code or nil
end

-- The function that reads one attribute out of an attribute array.
function wukong.hook_attributes()
  if detour.installed("attribute_reader") then return end
  local site
  for _, call in ipairs(T.scan_signature_all(T.module(), READER_CALL)) do
    local ok, target = pcall(detour.target, call)
    local code = ok and read_code(target, READER_RANGE)
    if code and detour.find(code:sub(1, 4), READER_START)[1] then
      local load = detour.find(code, READER_LOAD)[1]
      if load then
        local found = target + load + 6
        if site and site ~= found then error("The attribute code is ambiguous; this game build is not supported") end
        site = found
      end
    end
  end
  if site == nil then error("The attribute code was not found; load a save first") end
  detour.install("attribute_reader", site, 9)
end

function wukong.hook_cooldown()
  if detour.installed("skill_cooldown") then return end
  local site
  for _, match in ipairs(T.scan_signature_all(T.module(), COOLDOWN)) do
    local field = T.read_u8(match + 10)
    if field >= 0x30 and field <= 0x40 then
      if site then error("The cooldown code is ambiguous; this game build is not supported") end
      site = match + 0x1D
    end
  end
  if site == nil then error("The cooldown code was not found; load a save first") end
  detour.install("skill_cooldown", site, 9)
end
