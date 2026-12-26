[ENABLE]
aobscanmodule(di_no_recoil_site,gamedll_x64_rwdi.dll,F3 0F 10 83 7C 01 00 00 F3 0F 11 ?? ?? ?? ?? ?? ?? 48 8B)
assert(di_no_recoil_site,F3 0F 10 83 7C 01 00 00)
alloc(di_no_recoil_mem,0x1000,di_no_recoil_site)
label(di_no_recoil_return)

di_no_recoil_mem:
  xorps xmm0,xmm0
  movss dword ptr [rbx+0x160],xmm0
  movss dword ptr [rbx+0x164],xmm0
  jmp di_no_recoil_return

di_no_recoil_site:
  jmp di_no_recoil_mem
  nop 0x3
di_no_recoil_return:

registersymbol(di_no_recoil_site)

[DISABLE]
di_no_recoil_site:
  db F3 0F 10 83 7C 01 00 00

unregistersymbol(di_no_recoil_site)
dealloc(di_no_recoil_mem)
