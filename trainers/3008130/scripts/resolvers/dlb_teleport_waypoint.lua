local address = trainer.symbol("dlb_teleport_waypoint")
if address == nil then error("Required runtime symbol dlb_teleport_waypoint is not active") end
return address
