local address = trainer.symbol("hl_economy_zero_cost")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_economy_zero_cost")
end
return address

