local address = trainer.symbol("dir_save_position")
if address == nil then error("Required trainer component is not active: dir_save_position") end
return address
