local address = trainer.symbol("fc6_damage_multiplier")
if address == nil then error("Required trainer component is not active: fc6_damage_multiplier") end
return address
