[ENABLE]
aobscanmodule(bl3_open_golden_chest_site,Borderlands3.exe,75 07 48 8B ?? ?? ?? 00 00 48 83 C1 68 E8 ?? ?? ?? ?? 48 8B)
assert(bl3_open_golden_chest_site,75 07 48 8B ?? ?? ?? 00 00 48 83 C1 68)
alloc(bl3_open_golden_chest_mem,0x1000,bl3_open_golden_chest_site)
label(bl3_open_golden_chest_at_3)
label(bl3_open_golden_chest_return)
label(bl3_open_golden_chest_saved)

bl3_open_golden_chest_mem:
  jne bl3_open_golden_chest_at_3
  db 48 8B
  readmem(bl3_open_golden_chest_site+0x4,3)
  db 00 00

bl3_open_golden_chest_at_3:
  add rcx,0x68
  mov dword ptr [rcx+0x30],0
  jmp bl3_open_golden_chest_return

bl3_open_golden_chest_saved:
  readmem(bl3_open_golden_chest_site,13)

bl3_open_golden_chest_site:
  jmp bl3_open_golden_chest_mem
  nop 0x8
bl3_open_golden_chest_return:

registersymbol(bl3_open_golden_chest_site)
registersymbol(bl3_open_golden_chest_saved)

[DISABLE]
bl3_open_golden_chest_site:
  readmem(bl3_open_golden_chest_saved,13)

unregistersymbol(bl3_open_golden_chest_saved)
unregistersymbol(bl3_open_golden_chest_site)
dealloc(bl3_open_golden_chest_mem)
