local address = trainer.symbol("bl2_super_speed")
if address == nil then error("Required trainer component is not active: bl2_super_speed") end
return address
