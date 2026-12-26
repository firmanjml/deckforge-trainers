[ENABLE]
aobscanmodule(bl3_infinite_health_site,Borderlands3.exe,48 8B C8 48 8D 54 24 50 E8 ?? ?? ?? ?? 0F B6 44 24 ?? 3A ?? ?? ?? 00 00)
aobscanmodule(bl3_infinite_health_ref,Borderlands3.exe,F3 0F 11 ?? ?? ?? 00 00 45 84 C0 0F 85 ?? ?? ?? ?? 0F 2E ?? ?? ?? 00 00 75)
assert(bl3_infinite_health_site,48 8B C8 48 8D 54 24 50)
alloc(bl3_infinite_health_mem,0x1000,bl3_infinite_health_site)
label(bl3_infinite_health_return)

bl3_infinite_health_mem:
  mov rcx,rax
  db C7 81 // mov dword ptr [rcx], 0x47c34f80 <r1>
  readmem(bl3_infinite_health_ref+0x4,2)
  db 00 00 80 4F C3 47
  lea rdx,[rsp+0x50]
  jmp bl3_infinite_health_return

bl3_infinite_health_site:
  jmp bl3_infinite_health_mem
  nop 0x3
bl3_infinite_health_return:

registersymbol(bl3_infinite_health_site)

[DISABLE]
bl3_infinite_health_site:
  db 48 8B C8 48 8D 54 24 50

unregistersymbol(bl3_infinite_health_site)
dealloc(bl3_infinite_health_mem)
