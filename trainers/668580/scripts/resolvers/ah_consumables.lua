local address = trainer.symbol("ah_consumables")
if address == nil then error("Required trainer component is not active: ah_consumables") end
return address
