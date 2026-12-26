townfall.link_player()
local address = trainer.symbol("sht_teleport")
if address == nil then error("Required trainer component is not active: sht_teleport") end
return address
