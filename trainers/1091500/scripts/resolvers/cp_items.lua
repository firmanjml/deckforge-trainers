local address = trainer.symbol("cp_items")
if address == nil then error("Required trainer component is not active: cp_items") end
return address
