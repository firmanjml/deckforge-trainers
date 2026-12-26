local address = trainer.symbol("bl2_freeze_points")
if address == nil then error("Required trainer component is not active: bl2_freeze_points") end
return address
