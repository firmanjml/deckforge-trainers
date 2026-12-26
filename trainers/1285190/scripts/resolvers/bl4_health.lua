local address = trainer.symbol("bl4_health")
if address == nil then error("Required trainer component is not active: bl4_health") end
return address
