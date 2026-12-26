local address = trainer.symbol("fl_qlens_battery")
if address == nil then error("Required trainer component is not active: fl_qlens_battery") end
return address
