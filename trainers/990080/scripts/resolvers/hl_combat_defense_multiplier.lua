local address = trainer.symbol("hl_combat_defense_multiplier")
if address == nil then error("defense_runtime is not active") end
return address
