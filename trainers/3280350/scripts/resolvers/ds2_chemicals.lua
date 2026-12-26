local address = trainer.symbol("ds2_chemicals")
if address == nil then error("Required trainer component is not active: ds2_chemicals") end
return address
