local address = trainer.symbol("bl4_skill_duration")
if address == nil then error("Required trainer component is not active: bl4_skill_duration") end
return address
