local address = trainer.symbol("cp_health")
if address == nil then error("Required trainer component is not active: cp_health") end
return address
