local address = trainer.symbol("hl_exp_infinite")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_exp_infinite")
end
return address

