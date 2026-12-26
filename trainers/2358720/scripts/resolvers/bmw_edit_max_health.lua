wukong.hook_attributes()
local address = trainer.symbol("bmw_edit_max_health")
if address == nil then error("Required trainer component is not active: bmw_edit_max_health") end
return address
