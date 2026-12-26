[ENABLE]
aobscanmodule(dlb_infinite_ammo_0_context,gamedll_ph_x64_rwdi.dll,84 C0 0F 85 ?? ?? 00 00 ?? 8B ?? E8 ?? ?? ?? ?? 84 C0 0F 85 ?? ?? 00 00 0F 2F)
aobscanregion(dlb_infinite_ammo_0_site,dlb_infinite_ammo_0_context+0x0,dlb_infinite_ammo_0_context+0x1,84 C0)
assert(dlb_infinite_ammo_0_site,84 C0)
alloc(dlb_infinite_ammo_0_saved,2,dlb_infinite_ammo_0_site)
dlb_infinite_ammo_0_saved:
  readmem(dlb_infinite_ammo_0_site,2)
dlb_infinite_ammo_0_site:
  db 0C 01
registersymbol(dlb_infinite_ammo_0_site)
registersymbol(dlb_infinite_ammo_0_saved)

[DISABLE]
dlb_infinite_ammo_0_site:
  readmem(dlb_infinite_ammo_0_saved,2)
unregistersymbol(dlb_infinite_ammo_0_saved)
unregistersymbol(dlb_infinite_ammo_0_site)
dealloc(dlb_infinite_ammo_0_saved)
