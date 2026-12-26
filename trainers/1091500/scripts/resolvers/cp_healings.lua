local address = trainer.symbol("cp_healings")
if address == nil then error("Required trainer component is not active: cp_healings") end
return address
