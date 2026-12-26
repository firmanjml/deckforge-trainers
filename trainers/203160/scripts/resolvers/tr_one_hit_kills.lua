local address = trainer.symbol("tr_one_hit_kills")
if address == nil then error("Required trainer component is not active: tr_one_hit_kills") end
return address
