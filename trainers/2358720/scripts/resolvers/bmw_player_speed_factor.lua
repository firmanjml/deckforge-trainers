local address = trainer.symbol("bmw_player_speed_factor")
if address == nil then error("Required trainer component is not active: bmw_player_speed_factor") end
return address
