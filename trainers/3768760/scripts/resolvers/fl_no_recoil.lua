-- Each pattern belongs to a different build of the game.
local patterns = {
  { "C5 ?? 57 ?? ?? ?? ?? 2F ?? ?? 28 0F 83 ?? ?? 00 00", 11 },
  { "0F 57 ?? ?? 0F 2F ?? ?? 28 0F 83 ?? ?? 00 00", 9 },
}
for _, entry in ipairs(patterns) do
  local sites = trainer.scan_signature_all("007FirstLight.exe", entry[1])
  if #sites == 1 then return sites[1] + entry[2] end
end
error("Code was not found in this build of the game")
