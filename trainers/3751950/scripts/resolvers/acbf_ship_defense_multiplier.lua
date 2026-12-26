local address = trainer.symbol("acbf_ship_defense_multiplier")
if address == nil then error("Required trainer component is not active: acbf_ship_defense_multiplier") end
return address
