local address = trainer.symbol("tr_infinite_health")
if address == nil then error("Required trainer component is not active: tr_infinite_health") end
return address
