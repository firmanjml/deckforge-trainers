local address = trainer.symbol("cp_cbcapacity")
if address == nil then error("Required trainer component is not active: cp_cbcapacity") end
return address
