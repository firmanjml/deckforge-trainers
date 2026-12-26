local address = trainer.symbol("cp_dmgmul")
if address == nil then error("Required trainer component is not active: cp_dmgmul") end
return address
