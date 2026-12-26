local address = trainer.symbol("bsi_money_multiplier")
if address == nil then error("Required trainer component is not active: bsi_money_multiplier") end
return address
