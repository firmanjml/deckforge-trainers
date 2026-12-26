local address = trainer.symbol("grd_no_thirst")
if address == nil then error("Required trainer component is not active: grd_no_thirst") end
return address
