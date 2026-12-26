local address = trainer.symbol("ac4_money_multiplier")
if address == nil then error("Required trainer component is not active: ac4_money_multiplier") end
return address
