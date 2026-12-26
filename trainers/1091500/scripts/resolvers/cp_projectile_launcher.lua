local address = trainer.symbol("cp_projectile_launcher")
if address == nil then error("Required trainer component is not active: cp_projectile_launcher") end
return address
