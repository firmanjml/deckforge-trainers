local address = trainer.symbol("acbf_damage_multiplier")
if address == nil then error("Required trainer component is not active: acbf_damage_multiplier") end
return address
