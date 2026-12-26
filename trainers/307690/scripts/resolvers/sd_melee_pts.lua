local address = trainer.symbol("sd_melee_pts")
if address == nil then error("Required trainer component is not active: sd_melee_pts") end
return address
