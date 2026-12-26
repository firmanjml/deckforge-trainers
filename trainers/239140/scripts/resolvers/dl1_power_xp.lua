local address = trainer.symbol("dl1_power_xp")
if address == nil then error("Required trainer component is not active: dl1_power_xp") end
return address
