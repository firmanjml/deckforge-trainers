local address = trainer.symbol("fc6_vehicle_health")
if address == nil then error("Required trainer component is not active: fc6_vehicle_health") end
return address
