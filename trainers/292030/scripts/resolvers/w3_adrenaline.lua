local address = trainer.symbol("w3_adrenaline")
if address == nil then error("Required trainer component is not active: w3_adrenaline") end
return address
