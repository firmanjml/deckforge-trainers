wukong.hook_attributes()
local address = trainer.symbol("bmw_edit_shock")
if address == nil then error("Required trainer component is not active: bmw_edit_shock") end
return address
