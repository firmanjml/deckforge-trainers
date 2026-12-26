[ENABLE]
aobscanmodule(dlb_infinite_consumables_0_context,gamedll_ph_x64_rwdi.dll,48 83 C1 ?? E8 ?? ?? ?? ?? 48 85 C0 0F 84 ?? ?? 00 00 33 ?? ?? 39 ?? ?? ?? 00 00 74 ?? ?? 8B ?? ?? ?? 00 00 EB)
aobscanregion(dlb_infinite_consumables_0_site,dlb_infinite_consumables_0_context+0xC,dlb_infinite_consumables_0_context+0x11,0F 84 ?? ?? 00 00)
assert(dlb_infinite_consumables_0_site,0F 84 ?? ?? 00 00)
alloc(dlb_infinite_consumables_0_saved,6,dlb_infinite_consumables_0_site)
dlb_infinite_consumables_0_saved:
  readmem(dlb_infinite_consumables_0_site,6)
dlb_infinite_consumables_0_site:
  db 90 E9
  readmem(dlb_infinite_consumables_0_site+2,4)
registersymbol(dlb_infinite_consumables_0_site)
registersymbol(dlb_infinite_consumables_0_saved)
aobscanmodule(dlb_infinite_consumables_1_context,gamedll_ph_x64_rwdi.dll,74 ?? ?? 8B ?? ?? EB ?? ?? ?? 48 83 C1 ?? E8 ?? ?? ?? ?? 84 C0 74)
aobscanregion(dlb_infinite_consumables_1_site,dlb_infinite_consumables_1_context+0x13,dlb_infinite_consumables_1_context+0x14,84 C0)
assert(dlb_infinite_consumables_1_site,84 C0)
alloc(dlb_infinite_consumables_1_saved,2,dlb_infinite_consumables_1_site)
dlb_infinite_consumables_1_saved:
  readmem(dlb_infinite_consumables_1_site,2)
dlb_infinite_consumables_1_site:
  db 30 C0
registersymbol(dlb_infinite_consumables_1_site)
registersymbol(dlb_infinite_consumables_1_saved)

[DISABLE]
dlb_infinite_consumables_1_site:
  readmem(dlb_infinite_consumables_1_saved,2)
unregistersymbol(dlb_infinite_consumables_1_saved)
unregistersymbol(dlb_infinite_consumables_1_site)
dealloc(dlb_infinite_consumables_1_saved)
dlb_infinite_consumables_0_site:
  readmem(dlb_infinite_consumables_0_saved,6)
unregistersymbol(dlb_infinite_consumables_0_saved)
unregistersymbol(dlb_infinite_consumables_0_site)
dealloc(dlb_infinite_consumables_0_saved)
