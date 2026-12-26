local address = trainer.symbol("bl3_money")
if address == nil then error("Required trainer component is not active: bl3_money") end
return address
