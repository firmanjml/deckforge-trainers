local address = trainer.symbol("dlb_teleport")
if address == nil then error("Required runtime symbol dlb_teleport is not active") end
return address
