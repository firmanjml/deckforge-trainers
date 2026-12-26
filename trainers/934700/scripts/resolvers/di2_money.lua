local address = trainer.symbol("di2_money")
if address == nil then error("Required trainer component is not active: di2_money") end
return address
