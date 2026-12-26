local address = trainer.symbol("fc6_infinite_materials")
if address == nil then error("Required trainer component is not active: fc6_infinite_materials") end
return address
