local address = trainer.symbol("bl3_damage_to_enemies")
if address == nil then error("Required trainer component is not active: bl3_damage_to_enemies") end
return address
