local address = trainer.symbol("dir_exp_multiplier")
if address == nil then error("Required trainer component is not active: dir_exp_multiplier") end
return address
