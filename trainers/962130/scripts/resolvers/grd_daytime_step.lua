local address = trainer.symbol("grd_daytime_step")
if address == nil then error("Required trainer component is not active: grd_daytime_step") end
return address
