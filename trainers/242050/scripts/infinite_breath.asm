[ENABLE]
aobscanmodule(ac4_infinite_breath_site,AC4BFSP.exe,F3 0F 10 45 08 F3 0F 11 80 80 00 00 00 F3)
assert(ac4_infinite_breath_site,F3 0F 10 45 08)
alloc(ac4_infinite_breath_mem,0x1000,ac4_infinite_breath_site)
label(ac4_infinite_breath_return)

ac4_infinite_breath_mem:
  mov dword ptr [ebp+8],0x3f800000
  movss xmm0,dword ptr [ebp+8]
  jmp ac4_infinite_breath_return

ac4_infinite_breath_site:
  jmp ac4_infinite_breath_mem
ac4_infinite_breath_return:

registersymbol(ac4_infinite_breath_site)

[DISABLE]
ac4_infinite_breath_site:
  db F3 0F 10 45 08

unregistersymbol(ac4_infinite_breath_site)
dealloc(ac4_infinite_breath_mem)
