local address = trainer.symbol("grd_raw_science_value")
if address == nil then error("Required trainer component is not active: grd_raw_science_value") end
return address
