wukong.hook_attributes()
local address = trainer.symbol("bmw_edit_stamina_recovery")
if address == nil then error("Required trainer component is not active: bmw_edit_stamina_recovery") end
return address
