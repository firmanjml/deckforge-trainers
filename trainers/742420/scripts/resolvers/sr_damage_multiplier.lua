local address = trainer.symbol("sr_damage_multiplier")
if address == nil then error("Required trainer component is not active: sr_damage_multiplier") end
return address
