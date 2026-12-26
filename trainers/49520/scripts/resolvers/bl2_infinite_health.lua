local address = trainer.symbol("bl2_infinite_health")
if address == nil then error("Required trainer component is not active: bl2_infinite_health") end
return address
