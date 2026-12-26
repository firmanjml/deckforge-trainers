local address = trainer.symbol("doom_sentinel_batteries")
if address == nil then error("Required trainer component is not active: doom_sentinel_batteries") end
return address
