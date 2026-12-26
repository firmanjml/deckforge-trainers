local address = trainer.symbol("fl_damage_kill")
if address == nil then error("Required trainer component is not active: fl_damage_kill") end
return address
