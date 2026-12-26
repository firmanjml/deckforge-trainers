local address = trainer.symbol("grd_no_hunger")
if address == nil then error("Required trainer component is not active: grd_no_hunger") end
return address
