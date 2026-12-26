local address = trainer.symbol("lom_infinite_health")
if address == nil then error("Required trainer component is not active: lom_infinite_health") end
return address
