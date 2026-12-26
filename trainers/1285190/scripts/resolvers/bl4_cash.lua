local address = trainer.symbol("bl4_cash")
if address == nil then error("Required trainer component is not active: bl4_cash") end
return address
