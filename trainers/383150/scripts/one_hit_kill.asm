[ENABLE]
aobscanmodule(di_one_hit_kill_site,gamedll_x64_rwdi.dll,F3 0F 11 87 34 07 00 00 F3 0F 10 ?? ?? ?? ?? ?? 41 ?? ?? ?? 76)
assert(di_one_hit_kill_site,F3 0F 11 87 34 07 00 00)
alloc(di_one_hit_kill_mem,0x1000,di_one_hit_kill_site)
label(di_one_hit_kill_at_c)
label(di_one_hit_kill_return)

di_one_hit_kill_mem:
  comiss xmm0,dword ptr [rdi+0x734]
  jae di_one_hit_kill_at_c
  xorps xmm0,xmm0

di_one_hit_kill_at_c:
  movss dword ptr [rdi+0x734],xmm0
  jmp di_one_hit_kill_return

di_one_hit_kill_site:
  jmp di_one_hit_kill_mem
  nop 0x3
di_one_hit_kill_return:

registersymbol(di_one_hit_kill_site)

[DISABLE]
di_one_hit_kill_site:
  db F3 0F 11 87 34 07 00 00

unregistersymbol(di_one_hit_kill_site)
dealloc(di_one_hit_kill_mem)
