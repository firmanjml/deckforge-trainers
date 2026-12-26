local address = trainer.symbol("grd_movement_speed")
if address == nil then error("Required trainer component is not active: grd_movement_speed") end
return address
