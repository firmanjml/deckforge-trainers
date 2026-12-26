[ENABLE]
aobscanmodule(di_infinite_rage_scan,gamedll_x64_rwdi.dll,F3 0F 10 83 D8 1C 00 00 48 ?? ?? 48 8B ?? ?? ?? ?? ?? F3 0F 5E 40 08 F3 0F 11)
aobscanregion(di_infinite_rage_site,di_infinite_rage_scan+0x12,di_infinite_rage_scan+0x16,F3 0F 5E 40 08)
assert(di_infinite_rage_site,F3 0F 5E 40 08)
alloc(di_infinite_rage_mem,0x1000,di_infinite_rage_site)
label(di_infinite_rage_return)

di_infinite_rage_mem:
  movss xmm0,dword ptr [rax+8]
  movss dword ptr [rbx+0x1cd8],xmm0
  divss xmm0,dword ptr [rax+8]
  jmp di_infinite_rage_return

di_infinite_rage_site:
  jmp di_infinite_rage_mem
di_infinite_rage_return:

registersymbol(di_infinite_rage_site)

[DISABLE]
di_infinite_rage_site:
  db F3 0F 5E 40 08

unregistersymbol(di_infinite_rage_site)
dealloc(di_infinite_rage_mem)
