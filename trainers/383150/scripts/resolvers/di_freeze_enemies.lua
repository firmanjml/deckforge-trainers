local address = trainer.symbol("di_freeze_enemies")
if address == nil then error("Required trainer component is not active: di_freeze_enemies") end
return address
