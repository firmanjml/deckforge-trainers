local address = trainer.symbol("cp_speedmul")
if address == nil then error("Required trainer component is not active: cp_speedmul") end
return address
