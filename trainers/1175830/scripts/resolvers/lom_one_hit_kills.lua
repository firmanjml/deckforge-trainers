local address = trainer.symbol("lom_one_hit_kills")
if address == nil then error("Required trainer component is not active: lom_one_hit_kills") end
return address
