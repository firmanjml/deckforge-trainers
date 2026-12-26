wukong.hook_attributes()
local address = trainer.symbol("bmw_damage_multiplier")
if address == nil then error("Required trainer component is not active: bmw_damage_multiplier") end
return address
