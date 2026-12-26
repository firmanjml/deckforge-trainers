local address = trainer.symbol("dlb_infinite_xp")
if address == nil then error("Required runtime symbol dlb_infinite_xp is not active") end
return address
