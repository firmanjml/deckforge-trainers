local address = trainer.symbol("cp_fly_east")
if address == nil then error("Required trainer component is not active: cp_fly_east") end
return address
