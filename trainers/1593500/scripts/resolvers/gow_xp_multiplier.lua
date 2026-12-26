local address = trainer.symbol("gow_xp_multiplier")
if address == nil then error("Required trainer component is not active: gow_xp_multiplier") end
return address
