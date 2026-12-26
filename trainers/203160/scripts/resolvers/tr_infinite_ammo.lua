local address = trainer.symbol("tr_infinite_ammo")
if address == nil then error("Required trainer component is not active: tr_infinite_ammo") end
return address
