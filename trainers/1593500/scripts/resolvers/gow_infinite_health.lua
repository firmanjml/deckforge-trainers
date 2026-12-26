local address = trainer.symbol("gow_infinite_health")
if address == nil then error("Required trainer component is not active: gow_infinite_health") end
return address
