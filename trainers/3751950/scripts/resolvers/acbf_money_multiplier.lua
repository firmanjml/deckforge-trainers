local address = trainer.symbol("acbf_money_multiplier")
if address == nil then error("Required trainer component is not active: acbf_money_multiplier") end
return address
