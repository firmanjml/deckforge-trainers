local address = trainer.symbol("sd_edit_face")
if address == nil then error("Required trainer component is not active: sd_edit_face") end
return address
