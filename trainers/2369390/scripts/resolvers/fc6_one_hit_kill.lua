local address = trainer.symbol("fc6_one_hit_kill")
if address == nil then error("Required trainer component is not active: fc6_one_hit_kill") end
return address
