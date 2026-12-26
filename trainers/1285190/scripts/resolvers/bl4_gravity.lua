local address = trainer.symbol("bl4_gravity")
if address == nil then error("Required trainer component is not active: bl4_gravity") end
return address
