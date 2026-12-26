local address = trainer.symbol("di_infinite_stamina")
if address == nil then error("Required trainer component is not active: di_infinite_stamina") end
return address
