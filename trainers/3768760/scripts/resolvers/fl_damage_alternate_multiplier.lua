local address = trainer.symbol("fl_damage_alternate_multiplier")
if address == nil then error("Required trainer component is not active: fl_damage_alternate_multiplier") end
return address
