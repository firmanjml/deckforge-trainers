local address = trainer.symbol("ac4_infinite_ammo")
if address == nil then error("Required trainer component is not active: ac4_infinite_ammo") end
return address
