local address = trainer.symbol("cp_fly_south")
if address == nil then error("Required trainer component is not active: cp_fly_south") end
return address
