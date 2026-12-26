local address = trainer.symbol("fl_infinite_health")
if address == nil then error("Required trainer component is not active: fl_infinite_health") end
return address
