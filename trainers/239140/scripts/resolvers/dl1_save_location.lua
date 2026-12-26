local address = trainer.symbol("dl1_save_location")
if address == nil then error("Required trainer component is not active: dl1_save_location") end
return address
