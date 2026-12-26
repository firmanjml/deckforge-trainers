local address = trainer.symbol("grd_infinite_oxygen")
if address == nil then error("Required trainer component is not active: grd_infinite_oxygen") end
return address
