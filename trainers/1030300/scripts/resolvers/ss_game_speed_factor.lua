local address = trainer.symbol("ss_game_speed_factor")
if address == nil then error("Required trainer component is not active: ss_game_speed_factor") end
return address
