local address = trainer.symbol("doom_praetor_points")
if address == nil then error("Required trainer component is not active: doom_praetor_points") end
return address
