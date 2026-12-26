local address = trainer.symbol("ah_abilitycd")
if address == nil then error("Required trainer component is not active: ah_abilitycd") end
return address
