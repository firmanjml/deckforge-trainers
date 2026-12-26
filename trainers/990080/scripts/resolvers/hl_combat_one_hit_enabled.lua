local address = trainer.symbol("hl_combat_one_hit_enabled")
if address == nil then error("damage_runtime is not active") end
return address
