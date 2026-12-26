local address = trainer.symbol("bl2_one_hit_kill")
if address == nil then error("Required trainer component is not active: bl2_one_hit_kill") end
return address
