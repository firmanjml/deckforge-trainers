local address = trainer.symbol("cp_fly_north")
if address == nil then error("Required trainer component is not active: cp_fly_north") end
return address
