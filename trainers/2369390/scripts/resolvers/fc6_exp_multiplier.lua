local address = trainer.symbol("fc6_exp_multiplier")
if address == nil then error("Required trainer component is not active: fc6_exp_multiplier") end
return address
