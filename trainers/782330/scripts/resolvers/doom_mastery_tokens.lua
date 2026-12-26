local address = trainer.symbol("doom_mastery_tokens")
if address == nil then error("Required trainer component is not active: doom_mastery_tokens") end
return address
