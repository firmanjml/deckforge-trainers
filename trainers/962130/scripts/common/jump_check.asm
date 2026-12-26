[ENABLE]
aobscanmodule(grd_jump_check_site,Maine-Win64-Shipping.exe,84 C0 74 ?? F6 ?? ?? ?? 00 00 10 74 ?? F3 0F 10 ?? ?? ?? 00 00 0F 54 ?? ?? ?? ?? ?? 0F 2E)
assert(grd_jump_check_site,84 C0)
alloc(grd_jump_check_saved,0x1000,grd_jump_check_site)

grd_jump_check_saved:
  readmem(grd_jump_check_site,2)

grd_jump_check_site:
  db 0C 01

registersymbol(grd_jump_check_site)
registersymbol(grd_jump_check_saved)

[DISABLE]
grd_jump_check_site:
  readmem(grd_jump_check_saved,2)
unregistersymbol(grd_jump_check_saved)
unregistersymbol(grd_jump_check_site)
dealloc(grd_jump_check_saved)
