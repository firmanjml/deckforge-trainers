local address = trainer.symbol("ah_dmgmul")
if address == nil then error("Required trainer component is not active: ah_dmgmul") end
return address
