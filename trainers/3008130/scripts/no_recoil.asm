[ENABLE]
aobscanmodule(dlb_no_recoil_0_context,gamedll_ph_x64_rwdi.dll,74 ?? 0F 28 ?? F3 0F 59 ?? ?? ?? 00 00 F3 0F 59 ?? ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00)
aobscanregion(dlb_no_recoil_0_site,dlb_no_recoil_0_context+0x0,dlb_no_recoil_0_context+0x1,74 ??)
assert(dlb_no_recoil_0_site,74 ??)
alloc(dlb_no_recoil_0_saved,2,dlb_no_recoil_0_site)
dlb_no_recoil_0_saved:
  readmem(dlb_no_recoil_0_site,2)
dlb_no_recoil_0_site:
  db EB
  readmem(dlb_no_recoil_0_site+1,1)
registersymbol(dlb_no_recoil_0_site)
registersymbol(dlb_no_recoil_0_saved)

[DISABLE]
dlb_no_recoil_0_site:
  readmem(dlb_no_recoil_0_saved,2)
unregistersymbol(dlb_no_recoil_0_saved)
unregistersymbol(dlb_no_recoil_0_site)
dealloc(dlb_no_recoil_0_saved)
