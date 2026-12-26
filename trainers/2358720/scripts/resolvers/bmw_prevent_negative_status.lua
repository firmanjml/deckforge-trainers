wukong.hook_attributes()
local address = trainer.symbol("bmw_prevent_negative_status")
if address == nil then error("Required trainer component is not active: bmw_prevent_negative_status") end
return address
