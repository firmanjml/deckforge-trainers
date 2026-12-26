local address = trainer.symbol("ah_health")
if address == nil then error("Required trainer component is not active: ah_health") end
return address
