local address = trainer.symbol("fc6_pickup_multiplier")
if address == nil then error("Required trainer component is not active: fc6_pickup_multiplier") end
return address
