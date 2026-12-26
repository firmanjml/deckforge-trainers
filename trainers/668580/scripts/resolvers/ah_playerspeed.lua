local address = trainer.symbol("ah_playerspeed")
if address == nil then error("Required trainer component is not active: ah_playerspeed") end
return address
