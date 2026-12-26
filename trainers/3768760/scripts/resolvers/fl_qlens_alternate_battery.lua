local address = trainer.symbol("fl_qlens_alternate_battery")
if address == nil then error("Required trainer component is not active: fl_qlens_alternate_battery") end
return address
