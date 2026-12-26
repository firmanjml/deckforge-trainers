[ENABLE]
aobscanmodule(dlb_stealth_mode_0_context,gamedll_ph_x64_rwdi.dll,84 C0 75 ?? 83 ?? ?? ?? 00 00 2A 0F 94)
aobscanregion(dlb_stealth_mode_0_site,dlb_stealth_mode_0_context+0x2,dlb_stealth_mode_0_context+0x3,75 ??)
assert(dlb_stealth_mode_0_site,75 ??)
alloc(dlb_stealth_mode_0_saved,2,dlb_stealth_mode_0_site)
dlb_stealth_mode_0_saved:
  readmem(dlb_stealth_mode_0_site,2)
dlb_stealth_mode_0_site:
  db EB
  readmem(dlb_stealth_mode_0_site+1,1)
registersymbol(dlb_stealth_mode_0_site)
registersymbol(dlb_stealth_mode_0_saved)

[DISABLE]
dlb_stealth_mode_0_site:
  readmem(dlb_stealth_mode_0_saved,2)
unregistersymbol(dlb_stealth_mode_0_saved)
unregistersymbol(dlb_stealth_mode_0_site)
dealloc(dlb_stealth_mode_0_saved)
