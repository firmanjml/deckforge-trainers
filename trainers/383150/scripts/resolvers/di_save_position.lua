local address = trainer.symbol("di_save_position")
if address == nil then error("Required trainer component is not active: di_save_position") end
return address
