local address = trainer.symbol("acbf_damage_defense")
if address == nil then error("Required trainer component is not active: acbf_damage_defense") end
return address
