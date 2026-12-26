local address = trainer.symbol("bs1_money_multiplier")
if address == nil then error("Required trainer component is not active: bs1_money_multiplier") end
return address
