[ENABLE]
aobscanmodule(dlb_infinite_lockpick_durability_0_context,gamedll_ph_x64_rwdi.dll,F3 0F 5F ?? F3 0F 11 ?? ?? ?? 00 00 ?? 8B ?? ?? ?? 85 ?? 0F 84 ?? ?? 00 00 0F 2F)
aobscanregion(dlb_infinite_lockpick_durability_0_site,dlb_infinite_lockpick_durability_0_context+0x0,dlb_infinite_lockpick_durability_0_context+0xB,F3 0F 5F ?? F3 0F 11 ?? ?? ?? 00 00)
assert(dlb_infinite_lockpick_durability_0_site,F3 0F 5F ?? F3 0F 11 ?? ?? ?? 00 00)
alloc(dlb_infinite_lockpick_durability_0_saved,12,dlb_infinite_lockpick_durability_0_site)
dlb_infinite_lockpick_durability_0_saved:
  readmem(dlb_infinite_lockpick_durability_0_site,12)
dlb_infinite_lockpick_durability_0_site:
  db EB 0A
  nop 0xA
registersymbol(dlb_infinite_lockpick_durability_0_site)
registersymbol(dlb_infinite_lockpick_durability_0_saved)

[DISABLE]
dlb_infinite_lockpick_durability_0_site:
  readmem(dlb_infinite_lockpick_durability_0_saved,12)
unregistersymbol(dlb_infinite_lockpick_durability_0_saved)
unregistersymbol(dlb_infinite_lockpick_durability_0_site)
dealloc(dlb_infinite_lockpick_durability_0_saved)
