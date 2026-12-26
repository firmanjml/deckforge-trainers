local address = trainer.symbol("cd_daytime_add")
if address == nil then error("Required trainer component is not active: cd_daytime_add") end
return address
