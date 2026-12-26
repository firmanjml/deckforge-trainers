local address = trainer.symbol("acbf_teleport_marker")
if address == nil then error("Required trainer component is not active: acbf_teleport_marker") end
return address
