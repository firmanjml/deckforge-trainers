local address = trainer.symbol("dlb_jump_height")
if address == nil then error("Required runtime symbol dlb_jump_height is not active") end
return address
