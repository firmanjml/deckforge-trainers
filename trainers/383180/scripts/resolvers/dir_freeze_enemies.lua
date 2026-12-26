local address = trainer.symbol("dir_freeze_enemies")
if address == nil then error("Required trainer component is not active: dir_freeze_enemies") end
return address
