local address = trainer.symbol("cp_fly_height")
if address == nil then error("Required trainer component is not active: cp_fly_height") end
return address
