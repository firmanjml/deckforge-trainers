[ENABLE]
aobscanmodule(dir_no_recoil_site,gamedll_x64_rwdi.dll,F3 0F 10 83 7C 01 00 00 F3 0F 11 ?? ?? ?? ?? ?? ?? 48 8B)
assert(dir_no_recoil_site,F3 0F 10 83 7C 01 00 00)
alloc(dir_no_recoil_mem,0x1000,dir_no_recoil_site)
label(dir_no_recoil_return)

dir_no_recoil_mem:
  xorps xmm0,xmm0
  movss dword ptr [rbx+0x160],xmm0
  movss dword ptr [rbx+0x164],xmm0
  jmp dir_no_recoil_return

dir_no_recoil_site:
  jmp dir_no_recoil_mem
  nop 0x3
dir_no_recoil_return:

registersymbol(dir_no_recoil_site)

[DISABLE]
dir_no_recoil_site:
  db F3 0F 10 83 7C 01 00 00

unregistersymbol(dir_no_recoil_site)
dealloc(dir_no_recoil_mem)
