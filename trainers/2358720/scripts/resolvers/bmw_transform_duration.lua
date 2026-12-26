wukong.hook_attributes()
local address = trainer.symbol("bmw_transform_duration")
if address == nil then error("Required trainer component is not active: bmw_transform_duration") end
return address
