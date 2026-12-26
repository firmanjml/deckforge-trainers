local address = trainer.symbol("lom_money_amount")
if address == nil then error("Required trainer component is not active: lom_money_amount") end
return address
