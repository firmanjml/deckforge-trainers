local address = trainer.symbol("cp_perks")
if address == nil then error("Required trainer component is not active: cp_perks") end
return address
