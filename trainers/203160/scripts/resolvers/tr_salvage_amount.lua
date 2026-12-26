local address = trainer.symbol("tr_salvage_amount")
if address == nil then error("Required trainer component is not active: tr_salvage_amount") end
return address
