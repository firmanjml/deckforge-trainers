local address = trainer.symbol("bs1_infinite_health")
if address == nil then error("Required trainer component is not active: bs1_infinite_health") end
return address
