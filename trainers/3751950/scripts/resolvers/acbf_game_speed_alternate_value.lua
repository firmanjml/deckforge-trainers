local address = trainer.symbol("acbf_game_speed_alternate_value")
if address == nil then error("Required trainer component is not active: acbf_game_speed_alternate_value") end
return address
