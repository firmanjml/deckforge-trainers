wukong.hook_attributes()
local address = trainer.symbol("bmw_edit_damage_reduction")
if address == nil then error("Required trainer component is not active: bmw_edit_damage_reduction") end
return address
