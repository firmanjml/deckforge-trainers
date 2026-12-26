-- Each pattern belongs to a different build of the game.
local patterns = {
  { "85 ?? 0F 84 ?? ?? 00 00 C5 ?? 10 ?? 24 C5 ?? 2F ?? 0F 86 ?? ?? 00 00", 2 },
  { "85 ?? 0F 84 ?? ?? 00 00 F3 0F 10 ?? 24 ?? 0F 2F ?? 0F 86 ?? ?? 00 00", 2 },
}
for _, entry in ipairs(patterns) do
  local sites = trainer.scan_signature_all("007FirstLight.exe", entry[1])
  if #sites == 1 then return sites[1] + entry[2] end
end
error("Code was not found in this build of the game")
