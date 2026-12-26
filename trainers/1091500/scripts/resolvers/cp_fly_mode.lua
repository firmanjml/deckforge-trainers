local address = trainer.symbol("cp_fly_mode")
if address == nil then error("Required trainer component is not active: cp_fly_mode") end
return address
