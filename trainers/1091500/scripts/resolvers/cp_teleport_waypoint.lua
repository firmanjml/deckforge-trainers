local address = trainer.symbol("cp_teleport_waypoint")
if address == nil then error("Required trainer component is not active: cp_teleport_waypoint") end
return address
