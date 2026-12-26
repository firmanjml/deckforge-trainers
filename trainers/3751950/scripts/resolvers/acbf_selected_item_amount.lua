local address = trainer.symbol("acbf_selected_item_amount")
if address == nil then error("Required trainer component is not active: acbf_selected_item_amount") end
return address
