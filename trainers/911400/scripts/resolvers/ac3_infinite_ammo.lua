local address = trainer.symbol("ac3_infinite_ammo")
if address == nil then error("Required trainer component is not active: ac3_infinite_ammo") end
return address
