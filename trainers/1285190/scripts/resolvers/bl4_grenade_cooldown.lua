local address = trainer.symbol("bl4_grenade_cooldown")
if address == nil then error("Required trainer component is not active: bl4_grenade_cooldown") end
return address
