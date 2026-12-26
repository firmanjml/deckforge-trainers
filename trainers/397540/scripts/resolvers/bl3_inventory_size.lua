local address = trainer.symbol("bl3_inventory_size")
if address == nil then error("Required trainer component is not active: bl3_inventory_size") end
return address
