townfall.link_player()
townfall.hook_damage()
local address = trainer.symbol("sht_one_hit_kills")
if address == nil then error("Required trainer component is not active: sht_one_hit_kills") end
return address
