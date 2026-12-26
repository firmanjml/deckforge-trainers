townfall.link_flashlight()
local address = trainer.symbol("sht_flashlight_brightness")
if address == nil then error("Required trainer component is not active: sht_flashlight_brightness") end
return address
