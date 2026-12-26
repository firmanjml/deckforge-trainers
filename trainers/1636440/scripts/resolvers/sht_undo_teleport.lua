townfall.link_player()
local address = trainer.symbol("sht_undo_teleport")
if address == nil then error("Required trainer component is not active: sht_undo_teleport") end
return address
