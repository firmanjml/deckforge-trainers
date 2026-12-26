local address = trainer.symbol("di_exp_multiplier")
if address == nil then error("Required trainer component is not active: di_exp_multiplier") end
return address
