local address = trainer.symbol("acm_materials")
if address == nil then error("Required trainer component is not active: acm_materials") end
return address
