local address = trainer.symbol("di2_stamina")
if address == nil then error("Required trainer component is not active: di2_stamina") end
return address
