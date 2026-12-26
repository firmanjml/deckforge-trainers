local address = trainer.symbol("cp_components")
if address == nil then error("Required trainer component is not active: cp_components") end
return address
