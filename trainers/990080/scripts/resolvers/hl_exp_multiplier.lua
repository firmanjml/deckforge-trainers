local address = trainer.symbol("hl_exp_multiplier")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_exp_multiplier")
end
return address

