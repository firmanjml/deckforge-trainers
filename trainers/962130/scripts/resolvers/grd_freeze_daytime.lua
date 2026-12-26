local address = trainer.symbol("grd_freeze_daytime")
if address == nil then error("Required trainer component is not active: grd_freeze_daytime") end
return address
