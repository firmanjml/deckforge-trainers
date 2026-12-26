local address = trainer.symbol("doom_one_hit_kill")
if address == nil then error("Required trainer component is not active: doom_one_hit_kill") end
return address
