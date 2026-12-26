local address = trainer.symbol("gow_damage_multiplier")
if address == nil then error("Required trainer component is not active: gow_damage_multiplier") end
return address
