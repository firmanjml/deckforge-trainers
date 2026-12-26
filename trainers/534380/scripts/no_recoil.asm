[ENABLE]
aobscanmodule(dl2_no_recoil_scan,gamedll_ph_x64_rwdi.dll,74 ?? 0F 28 ?? ?? ?? ?? ?? ?? ?? ?? F3 0F 59 ?? ?? ?? 00 00 F3 0F 59 ?? ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00)
aobscanregion(dl2_no_recoil_site,dl2_no_recoil_scan+0x0,dl2_no_recoil_scan+0x1,74 ??)
assert(dl2_no_recoil_site,74 ??)
alloc(dl2_no_recoil_saved,16,dl2_no_recoil_site)
dl2_no_recoil_saved:
  readmem(dl2_no_recoil_site,2)
dl2_no_recoil_site:
  db EB
  readmem(dl2_no_recoil_site+1,1)
registersymbol(dl2_no_recoil_site)
registersymbol(dl2_no_recoil_saved)

[DISABLE]
dl2_no_recoil_site:
  readmem(dl2_no_recoil_saved,2)
unregistersymbol(dl2_no_recoil_saved)
unregistersymbol(dl2_no_recoil_site)
dealloc(dl2_no_recoil_saved)
