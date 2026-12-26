local address = trainer.symbol("cp_attributes")
if address == nil then error("Required trainer component is not active: cp_attributes") end
return address
