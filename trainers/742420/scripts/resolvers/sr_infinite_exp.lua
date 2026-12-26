local address = trainer.symbol("sr_infinite_exp")
if address == nil then error("Required trainer component is not active: sr_infinite_exp") end
return address
