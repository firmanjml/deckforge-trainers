local address = trainer.symbol("dlb_health_enabled")
if address == nil then error("Required runtime symbol dlb_health_enabled is not active") end
return address
