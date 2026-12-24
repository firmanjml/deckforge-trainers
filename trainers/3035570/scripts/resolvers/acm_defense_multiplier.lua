local address = trainer.symbol("acm_defense_multiplier")
if address == nil then error("Required trainer component is not active: acm_defense_multiplier") end
return address
