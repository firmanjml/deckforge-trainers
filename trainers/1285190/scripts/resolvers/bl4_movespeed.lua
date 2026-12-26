local address = trainer.symbol("bl4_movespeed")
if address == nil then error("Required trainer component is not active: bl4_movespeed") end
return address
