local address = trainer.symbol("dlb_materials")
if address == nil then error("Required runtime symbol dlb_materials is not active") end
return address
