townfall.link_player()
local address = trainer.symbol("sht_save_location")
if address == nil then error("Required trainer component is not active: sht_save_location") end
return address
