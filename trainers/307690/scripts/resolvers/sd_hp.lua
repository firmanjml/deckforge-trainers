local address = trainer.symbol("sd_hp")
if address == nil then error("Required trainer component is not active: sd_hp") end
return address
