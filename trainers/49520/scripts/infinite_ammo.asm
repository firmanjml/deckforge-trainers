[ENABLE]
aobscanmodule(bl2_infinite_ammo_site,Borderlands2.exe,F3 0F 11 4E 6C F3 0F 11 86 E4 00 00 00 EB 05)
assert(bl2_infinite_ammo_site,F3 0F 11 4E 6C)
alloc(bl2_infinite_ammo_mem,0x1000,bl2_infinite_ammo_site)
label(bl2_infinite_ammo_at_d)
label(bl2_infinite_ammo_return)

bl2_infinite_ammo_mem:
  cmp dword ptr [esi+0x68],4
  je bl2_infinite_ammo_at_d
  mov dword ptr [esi+0x58],0x4479c000

bl2_infinite_ammo_at_d:
  mov dword ptr [esi+0x6c],0x4479c000
  jmp bl2_infinite_ammo_return

bl2_infinite_ammo_site:
  jmp bl2_infinite_ammo_mem
bl2_infinite_ammo_return:

registersymbol(bl2_infinite_ammo_site)

[DISABLE]
bl2_infinite_ammo_site:
  db F3 0F 11 4E 6C

unregistersymbol(bl2_infinite_ammo_site)
dealloc(bl2_infinite_ammo_mem)
