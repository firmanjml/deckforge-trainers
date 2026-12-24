local address = trainer.symbol("acm_damage_multiplier")
if address == nil then error("Required trainer component is not active: acm_damage_multiplier") end
return address
