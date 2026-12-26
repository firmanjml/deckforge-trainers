local address = trainer.symbol("ds2_vehicle_battery")
if address == nil then error("Required trainer component is not active: ds2_vehicle_battery") end
return address
