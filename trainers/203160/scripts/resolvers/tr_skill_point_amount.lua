local address = trainer.symbol("tr_skill_point_amount")
if address == nil then error("Required trainer component is not active: tr_skill_point_amount") end
return address
