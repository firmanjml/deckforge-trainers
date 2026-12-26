local address = trainer.symbol("ds2_vehicle_durability")
if address == nil then error("Required trainer component is not active: ds2_vehicle_durability") end
return address
