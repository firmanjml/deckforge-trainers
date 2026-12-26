local address = trainer.symbol("sr_vehicle_multiplier")
if address == nil then error("Required trainer component is not active: sr_vehicle_multiplier") end
return address
