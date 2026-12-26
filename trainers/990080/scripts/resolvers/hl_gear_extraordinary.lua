local address = trainer.symbol("hl_gear_extraordinary")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_gear_extraordinary")
end
return address

