local address = trainer.symbol("gow_one_hit_kills")
if address == nil then error("Required trainer component is not active: gow_one_hit_kills") end
return address
