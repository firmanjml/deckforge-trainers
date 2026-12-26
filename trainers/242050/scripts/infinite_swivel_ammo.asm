[ENABLE]
aobscanmodule(ac4_infinite_swivel_ammo_site,AC4BFSP.exe,8B 41 3C 5E C3 CC CC)
assert(ac4_infinite_swivel_ammo_site,8B 41 3C 5E C3)
alloc(ac4_infinite_swivel_ammo_mem,0x1000,ac4_infinite_swivel_ammo_site)
label(ac4_infinite_swivel_ammo_return)

ac4_infinite_swivel_ammo_mem:
  mov eax,9
  mov dword ptr [ecx+0x3c],eax
  pop esi
  ret
  jmp ac4_infinite_swivel_ammo_return

ac4_infinite_swivel_ammo_site:
  jmp ac4_infinite_swivel_ammo_mem
ac4_infinite_swivel_ammo_return:

registersymbol(ac4_infinite_swivel_ammo_site)

[DISABLE]
ac4_infinite_swivel_ammo_site:
  db 8B 41 3C 5E C3

unregistersymbol(ac4_infinite_swivel_ammo_site)
dealloc(ac4_infinite_swivel_ammo_mem)
