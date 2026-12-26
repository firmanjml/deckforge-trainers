local address = trainer.symbol("dlb_save_location")
if address == nil then error("Required runtime symbol dlb_save_location is not active") end
return address
