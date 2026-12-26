local address = trainer.symbol("di_undo_teleport")
if address == nil then error("Required trainer component is not active: di_undo_teleport") end
return address
