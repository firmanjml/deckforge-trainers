local address = trainer.symbol("bmw_sparks_amount")
if address == nil then error("Required trainer component is not active: bmw_sparks_amount") end
return address
