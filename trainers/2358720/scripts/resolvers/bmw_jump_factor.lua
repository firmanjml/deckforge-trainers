local address = trainer.symbol("bmw_jump_factor")
if address == nil then error("Required trainer component is not active: bmw_jump_factor") end
return address
