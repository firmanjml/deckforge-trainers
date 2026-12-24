local address = trainer.symbol("acm_ammo_on")
if address == nil then error("Required trainer component is not active: acm_ammo_on") end
return address
