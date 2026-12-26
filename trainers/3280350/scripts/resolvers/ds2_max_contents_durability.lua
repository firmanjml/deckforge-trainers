local address = trainer.symbol("ds2_max_contents_durability")
if address == nil then error("Required trainer component is not active: ds2_max_contents_durability") end
return address
