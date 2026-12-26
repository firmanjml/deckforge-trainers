local address = trainer.symbol("bl2_super_jump")
if address == nil then error("Required trainer component is not active: bl2_super_jump") end
return address
