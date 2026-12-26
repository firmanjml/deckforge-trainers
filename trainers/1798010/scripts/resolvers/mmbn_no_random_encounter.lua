local address = trainer.symbol("mmbn_no_random_encounter")
if address == nil then error("Required trainer component is not active: mmbn_no_random_encounter") end
return address
