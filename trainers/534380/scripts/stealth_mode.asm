[ENABLE]
aobscanmodule(dl2_stealth_mode_scan,gamedll_ph_x64_rwdi.dll,84 C0 75 ?? 83 ?? ?? ?? 00 00 2A 0F 94)
aobscanregion(dl2_stealth_mode_site,dl2_stealth_mode_scan+0x2,dl2_stealth_mode_scan+0x3,75 ??)
assert(dl2_stealth_mode_site,75 ??)
alloc(dl2_stealth_mode_saved,16,dl2_stealth_mode_site)
dl2_stealth_mode_saved:
  readmem(dl2_stealth_mode_site,2)
dl2_stealth_mode_site:
  db EB
  readmem(dl2_stealth_mode_site+1,1)
registersymbol(dl2_stealth_mode_site)
registersymbol(dl2_stealth_mode_saved)

[DISABLE]
dl2_stealth_mode_site:
  readmem(dl2_stealth_mode_saved,2)
unregistersymbol(dl2_stealth_mode_saved)
unregistersymbol(dl2_stealth_mode_site)
dealloc(dl2_stealth_mode_saved)
