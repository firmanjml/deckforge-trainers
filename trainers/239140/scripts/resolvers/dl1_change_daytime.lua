local address = trainer.symbol("dl1_change_daytime")
if address == nil then error("Required trainer component is not active: dl1_change_daytime") end
return address
