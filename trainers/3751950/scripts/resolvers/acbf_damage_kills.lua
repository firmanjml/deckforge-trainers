local address = trainer.symbol("acbf_damage_kills")
if address == nil then error("Required trainer component is not active: acbf_damage_kills") end
return address
