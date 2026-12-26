local address = trainer.symbol("cp_maxweight")
if address == nil then error("Required trainer component is not active: cp_maxweight") end
return address
