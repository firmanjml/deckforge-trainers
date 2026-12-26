local address = trainer.symbol("doom_infinite_shield")
if address == nil then error("Required trainer component is not active: doom_infinite_shield") end
return address
