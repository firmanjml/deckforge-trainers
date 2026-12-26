local address = trainer.symbol("dir_infinite_health")
if address == nil then error("Required trainer component is not active: dir_infinite_health") end
return address
