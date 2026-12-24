local address = trainer.symbol("acm_resources")
if address == nil then error("Required trainer component is not active: acm_resources") end
return address
