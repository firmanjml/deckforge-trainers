[ENABLE]
aobscanmodule(bl3_vehicles_infinite_boost_site,Borderlands3.exe,48 8B CB 0F 28 F0 E8 ?? ?? ?? ?? 0F 28 ?? 48 85 ?? 0F 84 ?? ?? 00 00 48 85 ?? 0F 84)
aobscanmodule(bl3_vehicles_infinite_boost_ref,Borderlands3.exe,F3 0F 11 ?? ?? ?? 00 00 45 84 C0 0F 85 ?? ?? ?? ?? 0F 2E ?? ?? ?? 00 00 75)
assert(bl3_vehicles_infinite_boost_site,48 8B CB 0F 28 F0)
alloc(bl3_vehicles_infinite_boost_mem,0x1000,bl3_vehicles_infinite_boost_site)
label(bl3_vehicles_infinite_boost_return)

bl3_vehicles_infinite_boost_mem:
  db 48 8D 89 // lea rcx, [rcx] <r1>
  readmem(bl3_vehicles_infinite_boost_ref+0x4,2)
  db 00 00
  fld dword ptr [rcx+0xc]
  fstp dword ptr [rcx]
  mov rcx,rbx
  movaps xmm6,xmm0
  jmp bl3_vehicles_infinite_boost_return

bl3_vehicles_infinite_boost_site:
  jmp bl3_vehicles_infinite_boost_mem
  nop 0x1
bl3_vehicles_infinite_boost_return:

registersymbol(bl3_vehicles_infinite_boost_site)

[DISABLE]
bl3_vehicles_infinite_boost_site:
  db 48 8B CB 0F 28 F0

unregistersymbol(bl3_vehicles_infinite_boost_site)
dealloc(bl3_vehicles_infinite_boost_mem)
