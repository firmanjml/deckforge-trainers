wukong.hook_attributes()
local address = trainer.symbol("bmw_edit_critical_damage")
if address == nil then error("Required trainer component is not active: bmw_edit_critical_damage") end
return address
