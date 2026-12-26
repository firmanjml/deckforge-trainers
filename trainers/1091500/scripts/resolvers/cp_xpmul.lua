local address = trainer.symbol("cp_xpmul")
if address == nil then error("Required trainer component is not active: cp_xpmul") end
return address
