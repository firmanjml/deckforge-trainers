wukong.hook_attributes()
local address = trainer.symbol("bmw_exp_multiplier")
if address == nil then error("Required trainer component is not active: bmw_exp_multiplier") end
return address
