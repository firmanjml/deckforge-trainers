local address = trainer.symbol("sd_cop_pts")
if address == nil then error("Required trainer component is not active: sd_cop_pts") end
return address
