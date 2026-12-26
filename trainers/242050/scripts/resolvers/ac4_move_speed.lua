local address = trainer.symbol("ac4_move_speed")
if address == nil then error("Required trainer component is not active: ac4_move_speed") end
return address
