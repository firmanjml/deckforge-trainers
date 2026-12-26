local address = trainer.symbol("grd_infinite_health")
if address == nil then error("Required trainer component is not active: grd_infinite_health") end
return address
