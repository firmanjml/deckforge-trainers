local address = trainer.symbol("dlb_sprint_speed")
if address == nil then error("Required runtime symbol dlb_sprint_speed is not active") end
return address
