[ENABLE]
aobscanmodule(grd_easy_building_anchor,Maine-Win64-Shipping.exe,E8 ?? ?? ?? ?? 83 ?? ?? ?? 00 00 00 0F 85 ?? ?? 00 00 ?? 8B ?? 45 33)
aobscanregion(grd_easy_building_scan,grd_easy_building_anchor,grd_easy_building_anchor+0x200,8D 43 01 0F 45 C3 48 83 ?? 10 8B ?? ?? ?? ?? 75)
assert(grd_easy_building_scan,8D 43 01 0F 45 C3)

grd_easy_building_scan:
  db B8 0F 27 00 00 90
registersymbol(grd_easy_building_scan)

[DISABLE]
grd_easy_building_scan:
  db 8D 43 01 0F 45 C3
unregistersymbol(grd_easy_building_scan)
