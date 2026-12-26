local address = trainer.symbol("bl3_money_multiplier")
if address == nil then error("Required trainer component is not active: bl3_money_multiplier") end
return address
