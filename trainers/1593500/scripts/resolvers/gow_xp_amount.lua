local address = trainer.symbol("gow_xp_amount")
if address == nil then error("Required trainer component is not active: gow_xp_amount") end
return address
