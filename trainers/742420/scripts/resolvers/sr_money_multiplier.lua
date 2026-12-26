local address = trainer.symbol("sr_money_multiplier")
if address == nil then error("Required trainer component is not active: sr_money_multiplier") end
return address
