local address = trainer.symbol("tr_exp_multiplier")
if address == nil then error("Required trainer component is not active: tr_exp_multiplier") end
return address
