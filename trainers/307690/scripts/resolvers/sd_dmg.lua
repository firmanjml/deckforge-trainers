local address = trainer.symbol("sd_dmg")
if address == nil then error("Required trainer component is not active: sd_dmg") end
return address
