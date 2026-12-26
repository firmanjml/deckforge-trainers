[ENABLE]
aobscanmodule(dl1_one_hit_kill_site,gamedll_x64_rwdi.dll,F3 0F 10 78 7C BA FF FF FF FF)
assert(dl1_one_hit_kill_site,F3 0F 10 78 7C)
alloc(dl1_one_hit_kill_mem,0x1000,dl1_one_hit_kill_site)
label(dl1_one_hit_kill_return)

dl1_one_hit_kill_mem:
  cmp dword ptr [rax+0x7C],0x3F800000 // 1.0
  jle @f
  mov dword ptr [rax+0x78],0x3F800000
  mov dword ptr [rax+0x7C],0x3F800000
@@:
  movss xmm7,[rax+0x7C]
  jmp dl1_one_hit_kill_return

dl1_one_hit_kill_site:
  jmp dl1_one_hit_kill_mem
dl1_one_hit_kill_return:

registersymbol(dl1_one_hit_kill_site)

[DISABLE]
dl1_one_hit_kill_site:
  db F3 0F 10 78 7C

unregistersymbol(dl1_one_hit_kill_site)
dealloc(dl1_one_hit_kill_mem)
