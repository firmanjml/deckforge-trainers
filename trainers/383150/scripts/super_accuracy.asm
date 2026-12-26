[ENABLE]
aobscanmodule(di_super_accuracy_scan,gamedll_x64_rwdi.dll,F3 41 0F 11 84 24 FC 00 00 00 49 ?? ?? E8 ?? ?? ?? ?? 41 0F 2F 84 24 F8 00 00 00)
aobscanregion(di_super_accuracy_site,di_super_accuracy_scan+0x12,di_super_accuracy_scan+0x1A,41 0F 2F 84 24 F8 00 00 00)
assert(di_super_accuracy_site,41 0F 2F 84 24 F8 00 00 00)
alloc(di_super_accuracy_mem,0x1000,di_super_accuracy_site)
label(di_super_accuracy_return)

di_super_accuracy_mem:
  xorps xmm0,xmm0
  movss dword ptr [r12+0xf8],xmm0
  movss dword ptr [r12+0xfc],xmm0
  comiss xmm0,dword ptr [r12+0xf8]
  jmp di_super_accuracy_return

di_super_accuracy_site:
  jmp di_super_accuracy_mem
  nop 0x4
di_super_accuracy_return:

registersymbol(di_super_accuracy_site)

[DISABLE]
di_super_accuracy_site:
  db 41 0F 2F 84 24 F8 00 00 00

unregistersymbol(di_super_accuracy_site)
dealloc(di_super_accuracy_mem)
