local function need(name)
  local address = trainer.symbol(name)
  if address == nil then error("Required trainer component is not active: " .. name) end
  return address
end
local clock = trainer.read_pointer(need("cd_clock_object"))
if clock == nil or clock < 0x10000 then error("The game clock has not updated yet") end
return clock + 0x2B
