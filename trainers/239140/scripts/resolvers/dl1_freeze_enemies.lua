local address = trainer.symbol("dl1_freeze_enemies")
if address == nil then error("Required trainer component is not active: dl1_freeze_enemies") end
return address
