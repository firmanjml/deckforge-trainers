local address = trainer.symbol("sht_fov_degrees")
if address == nil then error("Required trainer component is not active: sht_fov_degrees") end
return address
