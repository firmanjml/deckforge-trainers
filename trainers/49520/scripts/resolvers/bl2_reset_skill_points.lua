local address = trainer.symbol("bl2_reset_skill_points")
if address == nil then error("Required trainer component is not active: bl2_reset_skill_points") end
return address
