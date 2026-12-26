local address = trainer.symbol("fl_damage_alternate_defense")
if address == nil then error("Required trainer component is not active: fl_damage_alternate_defense") end
return address
