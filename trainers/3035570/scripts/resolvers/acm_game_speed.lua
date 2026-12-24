local address = trainer.symbol("acm_game_speed")
if address == nil then error("Required trainer component is not active: acm_game_speed") end
return address
