local address = trainer.symbol("acbf_save_location")
if address == nil then error("Required trainer component is not active: acbf_save_location") end
return address
