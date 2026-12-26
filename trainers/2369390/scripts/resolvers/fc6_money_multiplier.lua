local address = trainer.symbol("fc6_money_multiplier")
if address == nil then error("Required trainer component is not active: fc6_money_multiplier") end
return address
