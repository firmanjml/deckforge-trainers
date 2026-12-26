local address = trainer.symbol("hl_combat_player_speed")
if address == nil then error("player_speed_runtime is not active") end
return address
