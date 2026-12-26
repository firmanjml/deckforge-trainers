wukong.hook_attributes()
local address = trainer.symbol("bmw_stamina_consumption")
if address == nil then error("Required trainer component is not active: bmw_stamina_consumption") end
return address
