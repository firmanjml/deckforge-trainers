local address = trainer.symbol("dlb_one_hit")
if address == nil then error("Required runtime symbol dlb_one_hit is not active") end
return address
