[ENABLE]
aobscanmodule(bl2_infinite_golden_keys_site,Borderlands2.exe,8B 52 08 8B 06 51 52 50 E8 ?? ?? ?? ?? 83 C4 ?? 5F 5E 5B 8B ?? 5D C2 04 00)
assert(bl2_infinite_golden_keys_site,8B 52 08 8B 06)
alloc(bl2_infinite_golden_keys_mem,0x1000,bl2_infinite_golden_keys_site)
label(bl2_infinite_golden_keys_return)

bl2_infinite_golden_keys_mem:
  mov edx,dword ptr [edx+8]
  mov word ptr [edx+1],0x63
  mov eax,dword ptr [esi]
  jmp bl2_infinite_golden_keys_return

bl2_infinite_golden_keys_site:
  jmp bl2_infinite_golden_keys_mem
bl2_infinite_golden_keys_return:

registersymbol(bl2_infinite_golden_keys_site)

[DISABLE]
bl2_infinite_golden_keys_site:
  db 8B 52 08 8B 06

unregistersymbol(bl2_infinite_golden_keys_site)
dealloc(bl2_infinite_golden_keys_mem)
