[ENABLE]
aobscanmodule(dir_one_hit_kill_site,gamedll_x64_rwdi.dll,F3 0F 11 87 34 07 00 00 F3 0F 10 ?? ?? ?? ?? ?? 41 ?? ?? ?? 76)
assert(dir_one_hit_kill_site,F3 0F 11 87 34 07 00 00)
alloc(dir_one_hit_kill_mem,0x1000,dir_one_hit_kill_site)
label(dir_one_hit_kill_at_c)
label(dir_one_hit_kill_return)

dir_one_hit_kill_mem:
  comiss xmm0,dword ptr [rdi+0x734]
  jae dir_one_hit_kill_at_c
  xorps xmm0,xmm0

dir_one_hit_kill_at_c:
  movss dword ptr [rdi+0x734],xmm0
  jmp dir_one_hit_kill_return

dir_one_hit_kill_site:
  jmp dir_one_hit_kill_mem
  nop 0x3
dir_one_hit_kill_return:

registersymbol(dir_one_hit_kill_site)

[DISABLE]
dir_one_hit_kill_site:
  db F3 0F 11 87 34 07 00 00

unregistersymbol(dir_one_hit_kill_site)
dealloc(dir_one_hit_kill_mem)
