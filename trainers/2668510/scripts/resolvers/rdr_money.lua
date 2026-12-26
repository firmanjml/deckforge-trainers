local address = trainer.symbol("rdr_item_base")
if address == nil then error("Required trainer component is not active: rdr_item_base") end
local base = trainer.read_pointer(address)
if base == nil or base < 0x10001 then error("Load a save first, then set the money value again") end
return base + 0x34D20
