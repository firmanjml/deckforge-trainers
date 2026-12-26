local address = trainer.symbol("sd_triad_pts")
if address == nil then error("Required trainer component is not active: sd_triad_pts") end
return address
