local address = trainer.symbol("ac4_teleport")
if address == nil then error("Required trainer component is not active: ac4_teleport") end
return address
