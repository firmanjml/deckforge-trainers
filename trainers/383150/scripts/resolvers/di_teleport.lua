local address = trainer.symbol("di_teleport")
if address == nil then error("Required trainer component is not active: di_teleport") end
return address
