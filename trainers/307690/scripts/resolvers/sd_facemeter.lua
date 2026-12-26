local address = trainer.symbol("sd_facemeter")
if address == nil then error("Required trainer component is not active: sd_facemeter") end
return address
