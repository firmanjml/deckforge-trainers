wukong.hook_attributes()
local address = trainer.symbol("bmw_defense_multiplier")
if address == nil then error("Required trainer component is not active: bmw_defense_multiplier") end
return address
