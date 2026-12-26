local address = trainer.symbol("fl_damage_defense")
if address == nil then error("Required trainer component is not active: fl_damage_defense") end
return address
