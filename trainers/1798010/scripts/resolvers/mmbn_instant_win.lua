local address = trainer.symbol("mmbn_instant_win")
if address == nil then error("Required trainer component is not active: mmbn_instant_win") end
return address
