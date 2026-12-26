local address = trainer.symbol("cp_money")
if address == nil then error("Required trainer component is not active: cp_money") end
return address
