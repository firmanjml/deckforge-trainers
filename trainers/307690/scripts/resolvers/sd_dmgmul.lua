local address = trainer.symbol("sd_dmgmul")
if address == nil then error("Required trainer component is not active: sd_dmgmul") end
return address
