local address = trainer.symbol("w3_save_location")
if address == nil then error("Required trainer component is not active: w3_save_location") end
return address
