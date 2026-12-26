local address = trainer.symbol("bmw_clicked_item_amount")
if address == nil then error("Required trainer component is not active: bmw_clicked_item_amount") end
return address
