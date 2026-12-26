local address = trainer.symbol("dlb_freeze_daytime")
if address == nil then error("Required runtime symbol dlb_freeze_daytime is not active") end
return address
