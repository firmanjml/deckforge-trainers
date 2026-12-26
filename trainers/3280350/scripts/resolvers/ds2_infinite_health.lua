local address = trainer.symbol("ds2_infinite_health")
if address == nil then error("Required trainer component is not active: ds2_infinite_health") end
return address
