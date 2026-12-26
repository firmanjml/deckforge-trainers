wukong.hook_attributes()
local address = trainer.symbol("bmw_infinite_focus")
if address == nil then error("Required trainer component is not active: bmw_infinite_focus") end
return address
