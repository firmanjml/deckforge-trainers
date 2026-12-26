local address = trainer.symbol("bl4_skill_cooldown")
if address == nil then error("Required trainer component is not active: bl4_skill_cooldown") end
return address
