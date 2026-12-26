local function need(name)
  local address = trainer.symbol(name)
  if address == nil then error("Required trainer component is not active: " .. name) end
  return address
end

-- Stat numbers moved between game updates; the build date of the exe tells them apart.
local module = trainer.find_module("CrimsonDesert.exe")
if module == nil then error("CrimsonDesert.exe is not loaded") end
local header = module.base + trainer.read_u32(module.base + 0x3C)
if trainer.read_u32(header) ~= 0x4550 then error("Could not read the game build date") end
local built = trainer.read_u32(header + 8)
trainer.write_i32(need("cd_defense_index"), built > 0x6A445880 and 5 or 4) -- 1 Jul 2026
return need("cd_defense_value")
