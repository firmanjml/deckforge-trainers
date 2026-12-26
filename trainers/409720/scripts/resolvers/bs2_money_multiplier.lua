local address = trainer.symbol("bs2_money_multiplier")
if address == nil then error("Required trainer component is not active: bs2_money_multiplier") end
return address
