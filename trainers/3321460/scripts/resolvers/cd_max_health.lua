local address = trainer.symbol("cd_max_health")
if address == nil then error("Required trainer component is not active: cd_max_health") end
return address
