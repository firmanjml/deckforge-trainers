local address = trainer.symbol("dlb_defense_multiplier")
if address == nil then error("Required runtime symbol dlb_defense_multiplier is not active") end
return address
