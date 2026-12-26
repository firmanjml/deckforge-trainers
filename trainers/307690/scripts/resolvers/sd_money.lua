local address = trainer.symbol("sd_money")
if address == nil then error("Required trainer component is not active: sd_money") end
return address
