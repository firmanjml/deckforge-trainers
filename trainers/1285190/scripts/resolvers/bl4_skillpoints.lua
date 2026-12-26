local address = trainer.symbol("bl4_skillpoints")
if address == nil then error("Required trainer component is not active: bl4_skillpoints") end
return address
