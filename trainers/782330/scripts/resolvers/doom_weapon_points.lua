local address = trainer.symbol("doom_weapon_points")
if address == nil then error("Required trainer component is not active: doom_weapon_points") end
return address
