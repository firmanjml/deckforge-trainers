local address = trainer.symbol("dir_money_multiplier")
if address == nil then error("Required trainer component is not active: dir_money_multiplier") end
return address
