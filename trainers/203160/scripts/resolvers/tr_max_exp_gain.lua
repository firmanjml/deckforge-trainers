local address = trainer.symbol("tr_max_exp_gain")
if address == nil then error("Required trainer component is not active: tr_max_exp_gain") end
return address
