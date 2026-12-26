local address = trainer.symbol("bl4_save_location")
if address == nil then error("Required trainer component is not active: bl4_save_location") end
return address
