local address = trainer.symbol("ds2_metals")
if address == nil then error("Required trainer component is not active: ds2_metals") end
return address
