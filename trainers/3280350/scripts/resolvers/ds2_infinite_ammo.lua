local address = trainer.symbol("ds2_infinite_ammo")
if address == nil then error("Required trainer component is not active: ds2_infinite_ammo") end
return address
