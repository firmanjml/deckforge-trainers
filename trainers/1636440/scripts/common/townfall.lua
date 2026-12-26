-- SILENT HILL: Townfall lookups on top of unreal.lua and detour.lua.

townfall = townfall or {}

local T = trainer

for _, name in ipairs({
  "TownfallPlayerCharacter", "Health",
  "Character", "CustomTimeDilation",
  "SpotLightComponent", "Intensity", "AttenuationRadius",
  "GameplayStatics", "ApplyDamage",
  "WeaponIndicatorUserWidget", "UpdateAmmoCounts",
}) do
  ue.names[#ue.names + 1] = name
end

local function symbol(name)
  local address = T.symbol(name)
  if address == nil then error("Required trainer component is not active: " .. name) end
  return address
end

-- Tells the player component where to read the player from.
function townfall.link_player()
  T.write_u32(symbol("sht_pawn_offset"), ue.offset("Controller", "Pawn"))
  T.write_u32(symbol("sht_dilation_offset"), ue.offset("Character", "CustomTimeDilation"))
  T.write_u64(symbol("sht_controller_slot"), ue.controller_slot())
end

function townfall.link_flashlight()
  T.write_u32(symbol("sht_intensity_offset"), ue.offset("SpotLightComponent", "Intensity"))
  T.write_u32(symbol("sht_radius_offset"), ue.offset("SpotLightComponent", "AttenuationRadius"))
end

function townfall.health()
  local pawn = ue.pawn()
  if not ue.is_a(pawn, "TownfallPlayerCharacter") then error("Load a save first") end
  return pawn + ue.offset("TownfallPlayerCharacter", "Health")
end

local function single(targets, what)
  local result
  for target in pairs(targets) do
    if result then error(what .. " is ambiguous; this game build is not supported") end
    result = target
  end
  if result == nil then error(what .. " was not found; this game build is not supported") end
  return result
end

-- The wrapper calls the function and stores the float it returns.
function townfall.hook_damage()
  if detour.installed("damage") then return end
  local address, code = ue.wrapper("GameplayStatics", "ApplyDamage")
  local targets = {}
  for _, at in ipairs(detour.find(code, "E8 ?? ?? ?? ?? F3 0F 11 ?? 48 83 C4")) do
    targets[detour.target(address + at)] = true
  end
  detour.install("damage", single(targets, "ApplyDamage"))
end

-- The function has no parameters, so the wrapper only advances the script
-- position (at +0x20 of its frame) and then calls or jumps to the function.
function townfall.hook_ammo_counts()
  if detour.installed("ammo_counts") then return end
  local address, code = ue.wrapper("WeaponIndicatorUserWidget", "UpdateAmmoCounts")
  local advances = { "03 ?? ?? 89 ?? 20", "01 ?? ?? 89 ?? 20" }
  for gap = 2, 9 do
    advances[#advances + 1] = "0F 95" .. (" ??"):rep(gap) .. " 01 ?? 20"
  end
  local targets = {}
  for _, advance in ipairs(advances) do
    for gap = 0, 8 do
      for _, branch in ipairs({ "E8", "E9" }) do
        local before = advance .. (" ??"):rep(gap)
        local _, length = before:gsub("%S+", "")
        for _, at in ipairs(detour.find(code, before .. " " .. branch .. " ?? ?? ?? ??")) do
          local call = address + at + length
          local region = T.region_of(call + 5 + T.read_i32(call + 1))
          if region and region.executable then targets[detour.target(call)] = true end
        end
      end
    end
  end
  detour.install("ammo_counts", single(targets, "UpdateAmmoCounts"))
end
