local address = trainer.symbol("lom_exp_multiplier")
if address == nil then error("Required trainer component is not active: lom_exp_multiplier") end
return address
