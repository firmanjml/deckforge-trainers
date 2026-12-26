[ENABLE]
aobscanmodule(dir_infinite_rage_scan,gamedll_x64_rwdi.dll,F3 0F 10 83 D8 1C 00 00 48 ?? ?? 48 8B ?? ?? ?? ?? ?? F3 0F 5E 40 08 F3 0F 11)
aobscanregion(dir_infinite_rage_site,dir_infinite_rage_scan+0x12,dir_infinite_rage_scan+0x16,F3 0F 5E 40 08)
assert(dir_infinite_rage_site,F3 0F 5E 40 08)
alloc(dir_infinite_rage_mem,0x1000,dir_infinite_rage_site)
label(dir_infinite_rage_return)

dir_infinite_rage_mem:
  movss xmm0,dword ptr [rax+8]
  movss dword ptr [rbx+0x1cd8],xmm0
  divss xmm0,dword ptr [rax+8]
  jmp dir_infinite_rage_return

dir_infinite_rage_site:
  jmp dir_infinite_rage_mem
dir_infinite_rage_return:

registersymbol(dir_infinite_rage_site)

[DISABLE]
dir_infinite_rage_site:
  db F3 0F 5E 40 08

unregistersymbol(dir_infinite_rage_site)
dealloc(dir_infinite_rage_mem)
