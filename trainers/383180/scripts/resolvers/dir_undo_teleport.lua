local address = trainer.symbol("dir_undo_teleport")
if address == nil then error("Required trainer component is not active: dir_undo_teleport") end
return address
