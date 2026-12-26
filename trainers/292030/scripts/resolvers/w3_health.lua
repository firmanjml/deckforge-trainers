local address = trainer.symbol("w3_health")
if address == nil then error("Required trainer component is not active: w3_health") end
return address
