local address = trainer.symbol("bl4_fov")
if address == nil then error("Required trainer component is not active: bl4_fov") end
return address
