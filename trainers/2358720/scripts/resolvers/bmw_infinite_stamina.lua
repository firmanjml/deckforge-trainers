wukong.hook_attributes()
local address = trainer.symbol("bmw_infinite_stamina")
if address == nil then error("Required trainer component is not active: bmw_infinite_stamina") end
return address
