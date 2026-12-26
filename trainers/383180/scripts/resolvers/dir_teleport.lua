local address = trainer.symbol("dir_teleport")
if address == nil then error("Required trainer component is not active: dir_teleport") end
return address
