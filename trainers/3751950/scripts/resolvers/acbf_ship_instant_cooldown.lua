local address = trainer.symbol("acbf_ship_instant_cooldown")
if address == nil then error("Required trainer component is not active: acbf_ship_instant_cooldown") end
return address
