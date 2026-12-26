local address = trainer.symbol("hl_loot_item_multiplier")
if address == nil then
  error("Required Hogwarts Legacy component is not active: hl_loot_item_multiplier")
end
return address

