local address = trainer.symbol("cp_freeze_daytime")
if address == nil then error("Required trainer component is not active: cp_freeze_daytime") end
return address
