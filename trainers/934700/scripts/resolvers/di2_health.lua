local address = trainer.symbol("di2_health")
if address == nil then error("Required trainer component is not active: di2_health") end
return address
