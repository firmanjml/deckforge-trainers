local address = trainer.symbol("bl2_max_bonus_stats")
if address == nil then error("Required trainer component is not active: bl2_max_bonus_stats") end
return address
