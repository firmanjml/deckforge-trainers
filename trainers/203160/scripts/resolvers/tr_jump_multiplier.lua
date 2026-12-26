local address = trainer.symbol("tr_jump_multiplier")
if address == nil then error("Required trainer component is not active: tr_jump_multiplier") end
return address
