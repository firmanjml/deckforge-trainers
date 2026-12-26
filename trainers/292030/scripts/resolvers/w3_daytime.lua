local address = trainer.symbol("w3_daytime")
if address == nil then error("Required trainer component is not active: w3_daytime") end
return address
