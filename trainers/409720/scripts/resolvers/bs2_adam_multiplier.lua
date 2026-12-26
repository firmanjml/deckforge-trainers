local address = trainer.symbol("bs2_adam_multiplier")
if address == nil then error("Required trainer component is not active: bs2_adam_multiplier") end
return address
