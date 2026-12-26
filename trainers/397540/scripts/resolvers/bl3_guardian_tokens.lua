local address = trainer.symbol("bl3_guardian_tokens")
if address == nil then error("Required trainer component is not active: bl3_guardian_tokens") end
return address
