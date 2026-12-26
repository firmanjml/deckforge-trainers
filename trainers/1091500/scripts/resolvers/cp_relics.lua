local address = trainer.symbol("cp_relics")
if address == nil then error("Required trainer component is not active: cp_relics") end
return address
