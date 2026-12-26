townfall.hook_ammo_counts()
local address = trainer.symbol("sht_infinite_ammo")
if address == nil then error("Required trainer component is not active: sht_infinite_ammo") end
return address
