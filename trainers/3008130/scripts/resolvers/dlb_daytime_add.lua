local address = trainer.symbol("dlb_daytime_add")
if address == nil then error("Required runtime symbol dlb_daytime_add is not active") end
return address
