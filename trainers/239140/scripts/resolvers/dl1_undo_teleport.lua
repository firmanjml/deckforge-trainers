local address = trainer.symbol("dl1_undo_teleport")
if address == nil then error("Required trainer component is not active: dl1_undo_teleport") end
return address
