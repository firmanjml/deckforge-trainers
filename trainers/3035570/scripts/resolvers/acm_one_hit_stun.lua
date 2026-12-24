local address = trainer.symbol("acm_one_hit_stun")
if address == nil then error("Required trainer component is not active: acm_one_hit_stun") end
return address
