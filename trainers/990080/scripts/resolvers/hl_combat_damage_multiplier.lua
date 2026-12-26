local address = trainer.symbol("hl_combat_damage_multiplier")
if address == nil then error("damage_runtime is not active") end
return address
