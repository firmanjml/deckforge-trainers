local address = trainer.symbol("bl4_vendingmachine_refresh")
if address == nil then error("Required trainer component is not active: bl4_vendingmachine_refresh") end
return address
