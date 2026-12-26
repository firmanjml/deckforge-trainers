wukong.hook_attributes()
local address = trainer.symbol("bmw_max_critical_chance")
if address == nil then error("Required trainer component is not active: bmw_max_critical_chance") end
return address
