local address = trainer.symbol("dlb_money")
if address == nil then error("Required runtime symbol dlb_money is not active") end
return address
