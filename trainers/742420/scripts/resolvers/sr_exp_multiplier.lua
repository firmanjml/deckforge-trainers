local address = trainer.symbol("sr_exp_multiplier")
if address == nil then error("Required trainer component is not active: sr_exp_multiplier") end
return address
