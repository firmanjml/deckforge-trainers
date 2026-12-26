local address = trainer.symbol("fo4_hp")
if address == nil then error("Required trainer component is not active: fo4_hp") end
return address
