local address = trainer.symbol("dir_player_speed")
if address == nil then error("Required trainer component is not active: dir_player_speed") end
return address
