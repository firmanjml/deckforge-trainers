local address = trainer.symbol("cp_xp")
if address == nil then error("Required trainer component is not active: cp_xp") end
return address
