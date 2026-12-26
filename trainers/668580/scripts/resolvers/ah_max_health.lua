local address = trainer.symbol("ah_max_health")
if address == nil then error("Required trainer component is not active: ah_max_health") end
return address
