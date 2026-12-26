[ENABLE]
aobscanmodule(bl2_infinite_shield_site,Borderlands2.exe,8B B8 6C 07 00 00 85 FF 75 2D F3 0F 7E)
assert(bl2_infinite_shield_site,8B B8 6C 07 00 00)
alloc(bl2_infinite_shield_mem,0x1000,bl2_infinite_shield_site)
label(bl2_no_shield)
label(bl2_infinite_shield_return)

bl2_infinite_shield_mem:
  mov edi,dword ptr [eax+0x76c]
  test edi,edi
  je bl2_no_shield
  mov dword ptr [edi+0x6c],0x47c34f80

bl2_no_shield:
  jmp bl2_infinite_shield_return

bl2_infinite_shield_site:
  jmp bl2_infinite_shield_mem
  nop 0x1
bl2_infinite_shield_return:

registersymbol(bl2_infinite_shield_site)

[DISABLE]
bl2_infinite_shield_site:
  db 8B B8 6C 07 00 00

unregistersymbol(bl2_infinite_shield_site)
dealloc(bl2_infinite_shield_mem)
