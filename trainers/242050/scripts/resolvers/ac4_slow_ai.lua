local address = trainer.symbol("ac4_slow_ai")
if address == nil then error("Required trainer component is not active: ac4_slow_ai") end
return address
