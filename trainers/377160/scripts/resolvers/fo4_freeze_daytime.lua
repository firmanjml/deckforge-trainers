local address = trainer.symbol("fo4_freeze_daytime")
if address == nil then error("Required trainer component is not active: fo4_freeze_daytime") end
return address
