local address = trainer.symbol("fc6_player_speed")
if address == nil then error("Required trainer component is not active: fc6_player_speed") end
return address
