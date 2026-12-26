local address = trainer.symbol("w3_toxicity")
if address == nil then error("Required trainer component is not active: w3_toxicity") end
return address
