local address = trainer.symbol("di_player_speed")
if address == nil then error("Required trainer component is not active: di_player_speed") end
return address
