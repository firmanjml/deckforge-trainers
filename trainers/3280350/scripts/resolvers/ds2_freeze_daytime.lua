local address = trainer.symbol("ds2_freeze_daytime")
if address == nil then error("Required trainer component is not active: ds2_freeze_daytime") end
return address
