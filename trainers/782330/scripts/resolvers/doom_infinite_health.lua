local address = trainer.symbol("doom_infinite_health")
if address == nil then error("Required trainer component is not active: doom_infinite_health") end
return address
