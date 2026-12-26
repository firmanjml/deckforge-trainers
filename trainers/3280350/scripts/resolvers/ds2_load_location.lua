local address = trainer.symbol("ds2_load_location")
if address == nil then error("Required trainer component is not active: ds2_load_location") end
return address
