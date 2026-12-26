local address = trainer.symbol("dlb_enter_beast")
if address == nil then error("Required runtime symbol dlb_enter_beast is not active") end
return address
