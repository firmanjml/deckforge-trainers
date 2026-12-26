local address = trainer.symbol("bl3_damage_to_player")
if address == nil then error("Required trainer component is not active: bl3_damage_to_player") end
return address
