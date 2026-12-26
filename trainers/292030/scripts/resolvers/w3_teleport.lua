local address = trainer.symbol("w3_teleport")
if address == nil then error("Required trainer component is not active: w3_teleport") end
return address
