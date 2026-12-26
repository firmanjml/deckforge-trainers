local address = trainer.symbol("acbf_oxygen_drain_rate")
if address == nil then error("Required trainer component is not active: acbf_oxygen_drain_rate") end
return address
