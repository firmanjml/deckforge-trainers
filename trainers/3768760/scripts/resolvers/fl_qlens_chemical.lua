local address = trainer.symbol("fl_qlens_chemical")
if address == nil then error("Required trainer component is not active: fl_qlens_chemical") end
return address
