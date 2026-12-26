[ENABLE]
aobscanmodule(dlb_infinite_throwables_0_context,gamedll_ph_x64_rwdi.dll,41 B8 03 00 00 00 ?? 8B ?? ?? 8B ?? FF ?? E9 ?? ?? 00 00)
aobscanregion(dlb_infinite_throwables_0_site,dlb_infinite_throwables_0_context+0x0,dlb_infinite_throwables_0_context+0x5,41 B8 03 00 00 00)
assert(dlb_infinite_throwables_0_site,41 B8 03 00 00 00)
alloc(dlb_infinite_throwables_0_saved,6,dlb_infinite_throwables_0_site)
dlb_infinite_throwables_0_saved:
  readmem(dlb_infinite_throwables_0_site,6)
dlb_infinite_throwables_0_site:
  db EB 0C 0F 1F 40 00
registersymbol(dlb_infinite_throwables_0_site)
registersymbol(dlb_infinite_throwables_0_saved)

[DISABLE]
dlb_infinite_throwables_0_site:
  readmem(dlb_infinite_throwables_0_saved,6)
unregistersymbol(dlb_infinite_throwables_0_saved)
unregistersymbol(dlb_infinite_throwables_0_site)
dealloc(dlb_infinite_throwables_0_saved)
