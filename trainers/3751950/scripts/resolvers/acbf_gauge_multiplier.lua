local address = trainer.symbol("acbf_gauge_multiplier")
if address == nil then error("Required trainer component is not active: acbf_gauge_multiplier") end
return address
