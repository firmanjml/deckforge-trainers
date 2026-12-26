local address = trainer.symbol("cp_skillprogression")
if address == nil then error("Required trainer component is not active: cp_skillprogression") end
return address
