local address = trainer.symbol("w3_money")
if address == nil then error("Required trainer component is not active: w3_money") end
return address
