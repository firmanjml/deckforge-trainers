townfall.link_player()
local address = trainer.symbol("sht_ai_speed")
if address == nil then error("Required trainer component is not active: sht_ai_speed") end
return address
