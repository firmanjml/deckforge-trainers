wukong.hook_attributes()
local address = trainer.symbol("bmw_will_multiplier")
if address == nil then error("Required trainer component is not active: bmw_will_multiplier") end
return address
