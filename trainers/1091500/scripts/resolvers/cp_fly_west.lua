local address = trainer.symbol("cp_fly_west")
if address == nil then error("Required trainer component is not active: cp_fly_west") end
return address
