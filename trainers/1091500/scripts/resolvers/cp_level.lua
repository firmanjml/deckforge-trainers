local address = trainer.symbol("cp_level")
if address == nil then error("Required trainer component is not active: cp_level") end
return address
