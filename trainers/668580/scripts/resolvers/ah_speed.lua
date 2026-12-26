local address = trainer.symbol("ah_speed")
if address == nil then error("Required trainer component is not active: ah_speed") end
return address
