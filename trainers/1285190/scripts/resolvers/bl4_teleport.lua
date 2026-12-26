local address = trainer.symbol("bl4_teleport")
if address == nil then error("Required trainer component is not active: bl4_teleport") end
return address
