local address = trainer.symbol("fo4_radiation")
if address == nil then error("Required trainer component is not active: fo4_radiation") end
return address
