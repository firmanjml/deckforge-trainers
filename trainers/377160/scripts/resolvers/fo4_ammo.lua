local address = trainer.symbol("fo4_ammo")
if address == nil then error("Required trainer component is not active: fo4_ammo") end
return address
