local address = trainer.symbol("cp_defmul")
if address == nil then error("Required trainer component is not active: cp_defmul") end
return address
