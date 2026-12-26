wukong.hook_attributes()
local address = trainer.symbol("bmw_infinite_gourd")
if address == nil then error("Required trainer component is not active: bmw_infinite_gourd") end
return address
