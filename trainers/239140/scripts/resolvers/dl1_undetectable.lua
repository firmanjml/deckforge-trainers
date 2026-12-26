local matches = trainer.scan_signature_all("gamedll_x64_rwdi.dll", "EB ?? F3 0F 59 ?? ?? ?? 00 00 F3 0F 58 B7 ?? ?? 00 00")
for _, match in ipairs(matches) do
  local field = trainer.read_u16(match + 0xE)
  if field >= 0x1400 and field <= 0x2400 then
    return match + 0xA
  end
end
error("Special zombie detection code was not found")
