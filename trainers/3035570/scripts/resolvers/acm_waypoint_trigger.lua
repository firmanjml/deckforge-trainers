local address = trainer.symbol("acm_waypoint_trigger")
if address == nil then error("Required trainer component is not active: acm_waypoint_trigger") end
return address
