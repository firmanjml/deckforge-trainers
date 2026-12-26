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

local stamina = 17
if built > 0x6AF25E80 then stamina = 25     -- 10 Nov 2026
elseif built > 0x6A694280 then stamina = 22 -- 29 Jul 2026
elseif built > 0x6A445880 then stamina = 20 -- 1 Jul 2026
elseif built > 0x6A0CF980 then stamina = 19 -- 20 May 2026
elseif built > 0x69EFF880 then stamina = 18 -- 28 Apr 2026
end
trainer.write_i32(need("cd_stamina_index"), stamina)
trainer.write_i32(need("cd_spirit_index"), stamina + 1)
return need("cd_infinite_stamina")
