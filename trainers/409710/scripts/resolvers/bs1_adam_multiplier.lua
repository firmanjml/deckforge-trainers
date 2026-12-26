local address = trainer.symbol("bs1_adam_multiplier")
if address == nil then error("Required trainer component is not active: bs1_adam_multiplier") end
return address
