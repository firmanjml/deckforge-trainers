local address = trainer.symbol("bmw_move_speed_alternate_factor")
if address == nil then error("Required trainer component is not active: bmw_move_speed_alternate_factor") end
return address
