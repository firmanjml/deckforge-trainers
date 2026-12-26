[ENABLE]
aobscanmodule(bl3_infinite_shield_site,Borderlands3.exe,48 8B C8 48 8D 55 10 E8 ?? ?? ?? ?? 48 8D 4D ?? E8 ?? ?? ?? ?? 48 ?? ?? E8)
aobscanmodule(bl3_infinite_shield_ref,Borderlands3.exe,F3 0F 11 ?? ?? ?? 00 00 45 84 C0 0F 85 ?? ?? ?? ?? 0F 2E ?? ?? ?? 00 00 75)
assert(bl3_infinite_shield_site,48 8B C8 48 8D 55 10)
alloc(bl3_infinite_shield_mem,0x1000,bl3_infinite_shield_site)
label(bl3_infinite_shield_return)

bl3_infinite_shield_mem:
  mov rcx,rax
  db 48 8D 89 // lea rcx, [rcx] <r1>
  readmem(bl3_infinite_shield_ref+0x4,2)
  db 00 00
  fld dword ptr [rcx+0xc]
  fstp dword ptr [rcx]
  mov rcx,rax
  lea rdx,[rbp+0x10]
  jmp bl3_infinite_shield_return

bl3_infinite_shield_site:
  jmp bl3_infinite_shield_mem
  nop 0x2
bl3_infinite_shield_return:

registersymbol(bl3_infinite_shield_site)

[DISABLE]
bl3_infinite_shield_site:
  db 48 8B C8 48 8D 55 10

unregistersymbol(bl3_infinite_shield_site)
dealloc(bl3_infinite_shield_mem)
