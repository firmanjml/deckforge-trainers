local address = trainer.symbol("acbf_location_slot")
if address == nil then error("Required trainer component is not active: acbf_location_slot") end
return address
