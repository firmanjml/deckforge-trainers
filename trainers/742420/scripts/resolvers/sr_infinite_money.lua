local address = trainer.symbol("sr_infinite_money")
if address == nil then error("Required trainer component is not active: sr_infinite_money") end
return address
