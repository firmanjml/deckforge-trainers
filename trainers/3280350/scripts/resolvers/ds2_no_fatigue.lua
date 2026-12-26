local address = trainer.symbol("ds2_no_fatigue")
if address == nil then error("Required trainer component is not active: ds2_no_fatigue") end
return address
