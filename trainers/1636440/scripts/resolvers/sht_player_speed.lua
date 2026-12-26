townfall.link_player()
local address = trainer.symbol("sht_player_speed")
if address == nil then error("Required trainer component is not active: sht_player_speed") end
return address
