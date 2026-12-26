local address = trainer.symbol("cp_fly_speed")
if address == nil then error("Required trainer component is not active: cp_fly_speed") end
return address
