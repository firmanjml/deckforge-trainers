local address = trainer.symbol("sd_cop_exp")
if address == nil then error("Required trainer component is not active: sd_cop_exp") end
return address
