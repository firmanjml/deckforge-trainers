local address = trainer.symbol("di2_playerspeed")
if address == nil then error("Required trainer component is not active: di2_playerspeed") end
return address
