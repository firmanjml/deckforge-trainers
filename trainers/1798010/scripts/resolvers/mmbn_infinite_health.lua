local address = trainer.symbol("mmbn_infinite_health")
if address == nil then error("Required trainer component is not active: mmbn_infinite_health") end
return address
