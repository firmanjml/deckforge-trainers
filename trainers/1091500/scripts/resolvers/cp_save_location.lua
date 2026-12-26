local address = trainer.symbol("cp_save_location")
if address == nil then error("Required trainer component is not active: cp_save_location") end
return address
