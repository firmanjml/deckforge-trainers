wukong.hook_attributes()
local address = trainer.symbol("bmw_super_damage")
if address == nil then error("Required trainer component is not active: bmw_super_damage") end
return address
