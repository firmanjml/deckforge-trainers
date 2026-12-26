local address = trainer.symbol("cd_location_slot")
if address == nil then error("Required trainer component is not active: cd_location_slot") end
return address
