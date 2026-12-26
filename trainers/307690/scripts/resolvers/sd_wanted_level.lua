local address = trainer.symbol("sd_wanted_level")
if address == nil then error("Required trainer component is not active: sd_wanted_level") end
return address
