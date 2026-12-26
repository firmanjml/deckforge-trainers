local address = trainer.symbol("sr_vehicle_health")
if address == nil then error("Required trainer component is not active: sr_vehicle_health") end
return address
