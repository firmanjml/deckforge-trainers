local address = trainer.symbol("ds2_go_to_waypoint")
if address == nil then error("Required trainer component is not active: ds2_go_to_waypoint") end
return address
