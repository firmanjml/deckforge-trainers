local address = trainer.symbol("dl1_slow_enemies")
if address == nil then error("Required trainer component is not active: dl1_slow_enemies") end
return address
