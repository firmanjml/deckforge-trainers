local address = trainer.symbol("di_money_multiplier")
if address == nil then error("Required trainer component is not active: di_money_multiplier") end
return address
