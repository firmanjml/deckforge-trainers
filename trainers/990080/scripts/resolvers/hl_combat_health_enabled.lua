local address = trainer.symbol("hl_combat_health_enabled")
if address == nil then error("health_runtime is not active") end
return address
