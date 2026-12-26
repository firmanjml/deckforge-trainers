local address = trainer.symbol("dlb_xp_multiplier")
if address == nil then error("Required runtime symbol dlb_xp_multiplier is not active") end
return address
