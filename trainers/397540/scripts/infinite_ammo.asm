[ENABLE]
aobscanmodule(bl3_infinite_ammo_site,Borderlands3.exe,48 8B C8 0F 28 CE E8 ?? ?? ?? ?? 48 8D ?? ?? ?? 00 00 E8 ?? ?? ?? ?? 48 8B ?? E8)
assert(bl3_infinite_ammo_site,48 8B C8 0F 28 CE)
alloc(bl3_infinite_ammo_mem,0x1000,bl3_infinite_ammo_site)
label(bl3_infinite_ammo_return)

bl3_infinite_ammo_mem:
  mov ecx,0x3e8
  cvtsi2ss xmm1,ecx
  mov rcx,rax
  jmp bl3_infinite_ammo_return

bl3_infinite_ammo_site:
  jmp bl3_infinite_ammo_mem
  nop 0x1
bl3_infinite_ammo_return:

registersymbol(bl3_infinite_ammo_site)

[DISABLE]
bl3_infinite_ammo_site:
  db 48 8B C8 0F 28 CE

unregistersymbol(bl3_infinite_ammo_site)
dealloc(bl3_infinite_ammo_mem)
