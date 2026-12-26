local address = trainer.symbol("sd_facemeter_duration")
if address == nil then error("Required trainer component is not active: sd_facemeter_duration") end
return address
