local address = trainer.symbol("w3_skill_points")
if address == nil then error("Required trainer component is not active: w3_skill_points") end
return address
