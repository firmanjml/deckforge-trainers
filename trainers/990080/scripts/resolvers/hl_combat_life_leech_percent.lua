local address = trainer.symbol("hl_combat_life_leech_percent")
if address == nil then error("life_leech_runtime is not active") end
return address
