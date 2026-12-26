local address = trainer.symbol("ah_energy")
if address == nil then error("Required trainer component is not active: ah_energy") end
return address
