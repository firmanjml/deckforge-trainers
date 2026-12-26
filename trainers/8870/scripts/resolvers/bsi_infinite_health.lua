local address = trainer.symbol("bsi_infinite_health")
if address == nil then error("Required trainer component is not active: bsi_infinite_health") end
return address
