local address = trainer.symbol("bl4_playerspeed")
if address == nil then error("Required trainer component is not active: bl4_playerspeed") end
return address
