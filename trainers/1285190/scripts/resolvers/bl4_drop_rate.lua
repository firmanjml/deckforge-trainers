local address = trainer.symbol("bl4_drop_rate")
if address == nil then error("Required trainer component is not active: bl4_drop_rate") end
return address
