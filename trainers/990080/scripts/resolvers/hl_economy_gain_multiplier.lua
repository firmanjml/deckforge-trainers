local address = trainer.symbol("hl_economy_gain_multiplier")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_economy_gain_multiplier")
end
return address

