local address = trainer.symbol("bl4_teleport_waypoint")
if address == nil then error("Required trainer component is not active: bl4_teleport_waypoint") end
return address
