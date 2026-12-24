local address = trainer.symbol("acm_health_on")
if address == nil then error("Required trainer component is not active: acm_health_on") end
return address
