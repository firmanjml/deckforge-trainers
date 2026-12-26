local address = trainer.symbol("hl_combat_combo_enabled")
if address == nil then error("combo_runtime is not active") end
return address
