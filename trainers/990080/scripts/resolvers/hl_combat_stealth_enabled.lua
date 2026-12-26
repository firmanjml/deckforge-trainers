local getter = trainer.symbol("hl_combat_stealth_site")
local holder = trainer.symbol("hl_player")
if getter == nil or holder == nil then
  error("stealth_runtime and player_pointer must be active")
end
local player = trainer.read_pointer(holder)
if player == 0 then error("Player pawn has not been captured yet") end
local offset = trainer.read_u32(getter + 3)
if offset ~= 0x3A20 then error("Unexpected stealth getter field") end
return player + offset
