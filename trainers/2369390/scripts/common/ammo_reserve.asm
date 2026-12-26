[ENABLE]
aobscanmodule(fc6_ammo_reserve_scan,FC_m64d3d12.dll,80 ?? ?? ?? 00 00 00 75 04 8B ?? EB ?? 8B ?? 48 ?? ?? E8)
aobscanregion(fc6_ammo_reserve_site,fc6_ammo_reserve_scan+0x7,fc6_ammo_reserve_scan+0x8,75 04)
assert(fc6_ammo_reserve_site,75 04)
alloc(fc6_ammo_reserve_saved,0x1000,fc6_ammo_reserve_site)

fc6_ammo_reserve_saved:
  readmem(fc6_ammo_reserve_site,2)

fc6_ammo_reserve_site:
  db 66 90

registersymbol(fc6_ammo_reserve_site)
registersymbol(fc6_ammo_reserve_saved)

[DISABLE]
fc6_ammo_reserve_site:
  readmem(fc6_ammo_reserve_saved,2)
unregistersymbol(fc6_ammo_reserve_saved)
unregistersymbol(fc6_ammo_reserve_site)
dealloc(fc6_ammo_reserve_saved)
