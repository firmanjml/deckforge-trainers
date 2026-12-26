local address = trainer.symbol("hl_gear_legendary")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_gear_legendary")
end
return address

