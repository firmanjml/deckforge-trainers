local address = trainer.symbol("dlb_damage_multiplier")
if address == nil then error("Required runtime symbol dlb_damage_multiplier is not active") end
return address
