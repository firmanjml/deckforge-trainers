[ENABLE]
aobscanmodule(dlb_no_reload_0_context,gamedll_ph_x64_rwdi.dll,84 C0 75 ?? ?? ?? ?? ?? ?? ?? FF ?? ?? ?? 00 00 83 ?? ?? ?? 00 00 ?? 75)
aobscanregion(dlb_no_reload_0_site,dlb_no_reload_0_context+0x0,dlb_no_reload_0_context+0x1,84 C0)
assert(dlb_no_reload_0_site,84 C0)
alloc(dlb_no_reload_0_saved,2,dlb_no_reload_0_site)
dlb_no_reload_0_saved:
  readmem(dlb_no_reload_0_site,2)
dlb_no_reload_0_site:
  db 0C 01
registersymbol(dlb_no_reload_0_site)
registersymbol(dlb_no_reload_0_saved)

[DISABLE]
dlb_no_reload_0_site:
  readmem(dlb_no_reload_0_saved,2)
unregistersymbol(dlb_no_reload_0_saved)
unregistersymbol(dlb_no_reload_0_site)
dealloc(dlb_no_reload_0_saved)
