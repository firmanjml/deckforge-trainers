local address = trainer.symbol("fo4_jumpheight")
if address == nil then error("Required trainer component is not active: fo4_jumpheight") end
return address
