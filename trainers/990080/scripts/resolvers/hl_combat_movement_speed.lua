local address = trainer.symbol("hl_combat_movement_speed")
if address == nil then error("movement_speed_runtime is not active") end
return address
