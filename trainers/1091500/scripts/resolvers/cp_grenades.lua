local address = trainer.symbol("cp_grenades")
if address == nil then error("Required trainer component is not active: cp_grenades") end
return address
