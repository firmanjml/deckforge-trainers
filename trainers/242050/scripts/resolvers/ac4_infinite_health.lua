local address = trainer.symbol("ac4_infinite_health")
if address == nil then error("Required trainer component is not active: ac4_infinite_health") end
return address
