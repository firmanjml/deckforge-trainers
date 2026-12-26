wukong.hook_attributes()
local address = trainer.symbol("bmw_transform_cooldown")
if address == nil then error("Required trainer component is not active: bmw_transform_cooldown") end
return address
