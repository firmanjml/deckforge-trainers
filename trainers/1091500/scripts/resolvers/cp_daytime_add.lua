local address = trainer.symbol("cp_daytime_add")
if address == nil then error("Required trainer component is not active: cp_daytime_add") end
return address
