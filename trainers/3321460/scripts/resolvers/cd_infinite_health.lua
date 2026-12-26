local address = trainer.symbol("cd_infinite_health")
if address == nil then error("Required trainer component is not active: cd_infinite_health") end
return address
