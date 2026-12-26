local address = trainer.symbol("ds2_time_speed")
if address == nil then error("Required trainer component is not active: ds2_time_speed") end
return address
