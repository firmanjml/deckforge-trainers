local address = trainer.symbol("fc6_infinite_exp")
if address == nil then error("Required trainer component is not active: fc6_infinite_exp") end
return address
