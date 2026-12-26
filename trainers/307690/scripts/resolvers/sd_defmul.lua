local address = trainer.symbol("sd_defmul")
if address == nil then error("Required trainer component is not active: sd_defmul") end
return address
