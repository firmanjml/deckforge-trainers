local address = trainer.symbol("cp_stamina")
if address == nil then error("Required trainer component is not active: cp_stamina") end
return address
