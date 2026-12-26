local address = trainer.symbol("hl_combat_max_health")
if address == nil then error("health_runtime is not active") end
return address
