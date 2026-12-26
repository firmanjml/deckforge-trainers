local address = trainer.symbol("sr_one_hit_kills")
if address == nil then error("Required trainer component is not active: sr_one_hit_kills") end
return address
