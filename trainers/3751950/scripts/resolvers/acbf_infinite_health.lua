local address = trainer.symbol("acbf_infinite_health")
if address == nil then error("Required trainer component is not active: acbf_infinite_health") end
return address
