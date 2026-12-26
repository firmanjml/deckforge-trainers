local address = trainer.symbol("cd_damage_alternate_kills")
if address == nil then error("Required trainer component is not active: cd_damage_alternate_kills") end
return address
