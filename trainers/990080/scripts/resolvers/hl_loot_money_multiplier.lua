local address = trainer.symbol("hl_loot_money_multiplier")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_loot_money_multiplier")
end
return address

