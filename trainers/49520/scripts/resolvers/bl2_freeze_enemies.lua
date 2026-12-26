local address = trainer.symbol("bl2_freeze_enemies")
if address == nil then error("Required trainer component is not active: bl2_freeze_enemies") end
return address
