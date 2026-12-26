local function need(name)
  local address = trainer.symbol(name)
  if address == nil then error("Required trainer component is not active: " .. name) end
  return address
end
local item = trainer.read_i32(need("cd_selected_item"))
if item == 0 then error("Open the inventory, select an item, then set the amount again") end
local edits = need("cd_item_edits")
local free = nil
for i = 0, 15 do
  local entry = edits + i * 8
  local kind = trainer.read_i32(entry)
  if kind == item then return entry + 4 end
  if kind == 0 and free == nil then free = entry end
end
if free == nil then error("Too many pending items: save and reload the game first") end
trainer.write_i32(free, item)
return free + 4
