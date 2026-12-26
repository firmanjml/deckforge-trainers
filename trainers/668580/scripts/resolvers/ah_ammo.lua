local address = trainer.symbol("ah_ammo")
if address == nil then error("Required trainer component is not active: ah_ammo") end
return address
