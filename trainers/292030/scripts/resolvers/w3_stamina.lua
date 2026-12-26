local address = trainer.symbol("w3_stamina")
if address == nil then error("Required trainer component is not active: w3_stamina") end
return address
