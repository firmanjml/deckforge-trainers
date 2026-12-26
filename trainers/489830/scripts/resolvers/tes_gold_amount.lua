local address = trainer.symbol("tes_gold_amount")
if address == nil then error("Required trainer component is not active: tes_gold_amount") end
return address
