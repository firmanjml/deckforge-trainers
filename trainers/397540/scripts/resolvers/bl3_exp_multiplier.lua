local address = trainer.symbol("bl3_exp_multiplier")
if address == nil then error("Required trainer component is not active: bl3_exp_multiplier") end
return address
