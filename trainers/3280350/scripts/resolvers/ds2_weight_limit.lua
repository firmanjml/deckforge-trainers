local address = trainer.symbol("ds2_weight_limit")
if address == nil then error("Required trainer component is not active: ds2_weight_limit") end
return address
