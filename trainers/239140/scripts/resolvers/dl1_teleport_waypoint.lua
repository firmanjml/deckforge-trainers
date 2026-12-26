local address = trainer.symbol("dl1_teleport_waypoint")
if address == nil then error("Required trainer component is not active: dl1_teleport_waypoint") end
return address
