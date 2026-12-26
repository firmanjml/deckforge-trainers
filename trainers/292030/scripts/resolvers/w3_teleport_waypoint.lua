local address = trainer.symbol("w3_teleport_waypoint")
if address == nil then error("Required trainer component is not active: w3_teleport_waypoint") end
return address
