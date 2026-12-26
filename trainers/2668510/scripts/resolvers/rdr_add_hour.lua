local address = trainer.symbol("rdr_add_hour")
if address == nil then error("Required trainer component is not active: rdr_add_hour") end
return address
