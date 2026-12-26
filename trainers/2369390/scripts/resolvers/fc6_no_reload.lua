local address = trainer.symbol("fc6_no_reload")
if address == nil then error("Required trainer component is not active: fc6_no_reload") end
return address
