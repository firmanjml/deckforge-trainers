local address = trainer.symbol("cp_ram")
if address == nil then error("Required trainer component is not active: cp_ram") end
return address
