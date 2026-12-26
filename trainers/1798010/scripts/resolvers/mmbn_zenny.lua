local address = trainer.symbol("mmbn_zenny")
if address == nil then error("Required trainer component is not active: mmbn_zenny") end
return address
