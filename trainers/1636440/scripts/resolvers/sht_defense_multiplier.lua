townfall.link_player()
townfall.hook_damage()
local address = trainer.symbol("sht_defense_multiplier")
if address == nil then error("Required trainer component is not active: sht_defense_multiplier") end
return address
