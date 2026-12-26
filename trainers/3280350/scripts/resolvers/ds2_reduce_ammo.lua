-- The matched call leads to the function that takes items away. The write that
-- lowers the amount is inside that function.
local module = "DS2.exe"
local call = trainer.scan_signature(module, "E8 ?? ?? ?? ?? 2B ?? ?? ?? 00 00 01 ?? ?? ?? 00 00 ?? 8B")
local start = call + 5 + trainer.read_i32(call + 1)
for _, site in ipairs(trainer.scan_signature_all(module, "8D 41 FF 89 83 ?? ?? 00 00 C6 ?? ?? ?? 00 00 00")) do
  if site >= start and site <= start + 0x400 then return site end
end
error("Item use code was not found")
