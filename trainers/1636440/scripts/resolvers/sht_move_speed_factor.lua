townfall.link_player()
local address = trainer.symbol("sht_move_speed_factor")
if address == nil then error("Required trainer component is not active: sht_move_speed_factor") end
return address
