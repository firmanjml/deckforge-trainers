[ENABLE]
aobscanmodule(ac4_ship_site,AC4BFSP.exe,D9 5D FC 8B 06 8B ?? ?? ?? ?? ?? 8B CE FF D2 D8)
assert(ac4_ship_site,D9 5D FC 8B 06)
alloc(ac4_ship_mem,0x1000,ac4_ship_site)
label(ac4_ship_return)
label(ac4_ship)

ac4_ship_mem:
  mov dword ptr [ac4_ship],ecx
  fstp dword ptr [ebp-4]
  mov eax,dword ptr [esi]
  jmp ac4_ship_return

align 0x10
ac4_ship:
  dd 0

ac4_ship_site:
  jmp ac4_ship_mem
ac4_ship_return:

registersymbol(ac4_ship_site)
registersymbol(ac4_ship)

[DISABLE]
ac4_ship_site:
  db D9 5D FC 8B 06

unregistersymbol(ac4_ship)
unregistersymbol(ac4_ship_site)
dealloc(ac4_ship_mem)
