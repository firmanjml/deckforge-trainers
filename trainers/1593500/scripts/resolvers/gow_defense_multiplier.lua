local address = trainer.symbol("gow_defense_multiplier")
if address == nil then error("Required trainer component is not active: gow_defense_multiplier") end
return address
