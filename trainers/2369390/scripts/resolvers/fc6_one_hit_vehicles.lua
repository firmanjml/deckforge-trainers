local address = trainer.symbol("fc6_one_hit_vehicles")
if address == nil then error("Required trainer component is not active: fc6_one_hit_vehicles") end
return address
