[ENABLE]
aobscanmodule(fl_infinite_ammo_site,007FirstLight.exe,2B 43 08 3B 4B 08 ?? 0F 46 ?? 89 ?? 3B ?? 74)
assert(fl_infinite_ammo_site,2B 43 08 3B 4B 08)
alloc(fl_infinite_ammo_mem,0x1000,fl_infinite_ammo_site)
label(fl_infinite_ammo_return)
label(fl_infinite_ammo_saved)

fl_infinite_ammo_mem:
  mov eax,0x3E7
  test eax,eax
  jmp fl_infinite_ammo_return

fl_infinite_ammo_saved:
  readmem(fl_infinite_ammo_site,6)

fl_infinite_ammo_site:
  jmp fl_infinite_ammo_mem
  nop 0x1
fl_infinite_ammo_return:

registersymbol(fl_infinite_ammo_site)
registersymbol(fl_infinite_ammo_saved)

[DISABLE]
fl_infinite_ammo_site:
  readmem(fl_infinite_ammo_saved,6)

unregistersymbol(fl_infinite_ammo_saved)
unregistersymbol(fl_infinite_ammo_site)
dealloc(fl_infinite_ammo_mem)
