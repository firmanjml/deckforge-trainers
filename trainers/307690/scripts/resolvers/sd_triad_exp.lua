local address = trainer.symbol("sd_triad_exp")
if address == nil then error("Required trainer component is not active: sd_triad_exp") end
return address
