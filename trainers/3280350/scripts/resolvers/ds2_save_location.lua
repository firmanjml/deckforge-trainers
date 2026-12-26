local address = trainer.symbol("ds2_save_location")
if address == nil then error("Required trainer component is not active: ds2_save_location") end
return address
