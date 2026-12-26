local address = trainer.symbol("bl3_teleport")
if address == nil then error("Required trainer component is not active: bl3_teleport") end
return address
