[ENABLE]
aobscanmodule(di2_health_hook_site,DeadIsland-Win64-Shipping.exe,F3 0F 10 90 F8 00 00 00 F3 0F 59 ?? ?? ?? ?? ?? F3 0F 10 88 9C 01 00 00 E9)
assert(di2_health_hook_site,F3 0F 10 90 F8 00 00 00)
alloc(di2_health_hook_mem,0x1000,di2_health_hook_site)
label(di2_health_hook_return)
label(di2_health_hook_code)
label(di2_health)

di2_health_hook_mem:
  cmp dword ptr [di2_health],0x1
  jne di2_health_hook_code
  mov dword ptr [rax+0x178],0x461C3C00

di2_health_hook_code:
  movss xmm2,[rax+0xF8]
  jmp di2_health_hook_return

align 0x10
di2_health:
  dd 0

di2_health_hook_site:
  jmp di2_health_hook_mem
  nop 0x3
di2_health_hook_return:
registersymbol(di2_health_hook_site)
registersymbol(di2_health)

[DISABLE]
di2_health_hook_site:
  db F3 0F 10 90 F8 00 00 00
unregistersymbol(di2_health)
unregistersymbol(di2_health_hook_site)
dealloc(di2_health_hook_mem)
