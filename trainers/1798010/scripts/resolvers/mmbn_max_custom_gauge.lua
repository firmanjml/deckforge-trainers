local address = trainer.symbol("mmbn_max_custom_gauge")
if address == nil then error("Required trainer component is not active: mmbn_max_custom_gauge") end
return address
