local address = trainer.symbol("dl1_infinite_health")
if address == nil then error("Required trainer component is not active: dl1_infinite_health") end
return address
