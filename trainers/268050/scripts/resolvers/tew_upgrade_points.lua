local address = trainer.symbol("tew_upgrade_points")
if address == nil then error("Required trainer component is not active: tew_upgrade_points") end
return address
