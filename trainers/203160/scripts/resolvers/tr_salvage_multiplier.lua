local address = trainer.symbol("tr_salvage_multiplier")
if address == nil then error("Required trainer component is not active: tr_salvage_multiplier") end
return address
