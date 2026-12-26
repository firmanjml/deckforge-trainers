local address = trainer.symbol("rdr_freeze_daytime")
if address == nil then error("Required trainer component is not active: rdr_freeze_daytime") end
return address
