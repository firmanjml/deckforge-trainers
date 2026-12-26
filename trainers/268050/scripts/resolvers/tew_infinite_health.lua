local address = trainer.symbol("tew_infinite_health")
if address == nil then error("Required trainer component is not active: tew_infinite_health") end
return address
