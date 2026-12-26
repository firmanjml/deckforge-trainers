local address = trainer.symbol("ah_defmul")
if address == nil then error("Required trainer component is not active: ah_defmul") end
return address
