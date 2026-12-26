local address = trainer.symbol("fc6_teleport")
if address == nil then error("Required trainer component is not active: fc6_teleport") end
return address
