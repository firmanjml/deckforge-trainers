[ENABLE]
aobscanmodule(dlb_infinite_jumps_0_context,gamedll_ph_x64_rwdi.dll,8B ?? ?? ?? 00 00 85 ?? 7E ?? ?? 3B ?? 7F ?? B0 01 EB ?? ?? C0 84 C0 74 ?? E8)
aobscanregion(dlb_infinite_jumps_0_site,dlb_infinite_jumps_0_context+0x15,dlb_infinite_jumps_0_context+0x16,84 C0)
assert(dlb_infinite_jumps_0_site,84 C0)
alloc(dlb_infinite_jumps_0_saved,2,dlb_infinite_jumps_0_site)
dlb_infinite_jumps_0_saved:
  readmem(dlb_infinite_jumps_0_site,2)
dlb_infinite_jumps_0_site:
  db 0C 01
registersymbol(dlb_infinite_jumps_0_site)
registersymbol(dlb_infinite_jumps_0_saved)

[DISABLE]
dlb_infinite_jumps_0_site:
  readmem(dlb_infinite_jumps_0_saved,2)
unregistersymbol(dlb_infinite_jumps_0_saved)
unregistersymbol(dlb_infinite_jumps_0_site)
dealloc(dlb_infinite_jumps_0_saved)
