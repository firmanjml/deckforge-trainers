wukong.hook_cooldown()
local address = trainer.symbol("bmw_spell_cooldown")
if address == nil then error("Required trainer component is not active: bmw_spell_cooldown") end
return address
