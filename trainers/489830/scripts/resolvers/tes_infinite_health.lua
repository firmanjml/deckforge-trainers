local address = trainer.symbol("tes_infinite_health")
if address == nil then error("Required trainer component is not active: tes_infinite_health") end
return address
