[ENABLE]
aobscanmodule(dlb_easy_lockpicking_0_context,gamedll_ph_x64_rwdi.dll,76 ?? 38 ?? ?? 74 ?? 0F 2F ?? 77 ?? 73 ?? 0F 57 ?? ?? ?? ?? ?? EB)
aobscanregion(dlb_easy_lockpicking_0_site,dlb_easy_lockpicking_0_context+0x0,dlb_easy_lockpicking_0_context+0x1,76 ??)
assert(dlb_easy_lockpicking_0_site,76 ??)
alloc(dlb_easy_lockpicking_0_saved,2,dlb_easy_lockpicking_0_site)
dlb_easy_lockpicking_0_saved:
  readmem(dlb_easy_lockpicking_0_site,2)
dlb_easy_lockpicking_0_site:
  db EB
  readmem(dlb_easy_lockpicking_0_site+1,1)
registersymbol(dlb_easy_lockpicking_0_site)
registersymbol(dlb_easy_lockpicking_0_saved)

[DISABLE]
dlb_easy_lockpicking_0_site:
  readmem(dlb_easy_lockpicking_0_saved,2)
unregistersymbol(dlb_easy_lockpicking_0_saved)
unregistersymbol(dlb_easy_lockpicking_0_site)
dealloc(dlb_easy_lockpicking_0_saved)
