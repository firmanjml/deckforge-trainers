[ENABLE]
aobscanmodule(bl4_health_hook_site,Borderlands4.exe,F3 0F 10 90 C8 00 00 00 F3 0F 5C ?? F3 0F 5E ?? 0F 57 ?? ?? ?? ?? ?? ?? ?? ?? ?? 0F 57 ?? ?? ?? ?? E8 ?? ?? ?? ?? F3)
assert(bl4_health_hook_site,F3 0F 10 90 C8 00 00 00)
alloc(bl4_health_hook_mem,0x1000,bl4_health_hook_site)
label(bl4_health_hook_return)
label(bl4_health_hook_code)
label(bl4_health)
label(bl4_max_health)
label(bl4_health_hook_float_0)
label(bl4_player_health)

bl4_health_hook_mem:
  mov [bl4_player_health],rax
  cmp dword ptr [bl4_health],0x1
  jne @f
  movss xmm2,[rax+0x30]
  movss [rax+0xC8],xmm2
@@:
  movss xmm2,[bl4_max_health]
  comiss xmm2,[bl4_health_hook_float_0]
  jbe bl4_health_hook_code
  movss [rax+0x30],xmm2

bl4_health_hook_code:
  movss xmm2,[rax+0xC8]
  jmp bl4_health_hook_return

align 0x10
bl4_health:
  dd 0

bl4_max_health:
  dd 0

align 0x10
bl4_health_hook_float_0:
  dd 0

align 0x10
bl4_player_health:
  dd 0

bl4_health_hook_site:
  jmp bl4_health_hook_mem
  nop 0x3
bl4_health_hook_return:
registersymbol(bl4_health_hook_site)
registersymbol(bl4_health)
registersymbol(bl4_max_health)
registersymbol(bl4_player_health)

[DISABLE]
bl4_health_hook_site:
  db F3 0F 10 90 C8 00 00 00
unregistersymbol(bl4_player_health)
unregistersymbol(bl4_max_health)
unregistersymbol(bl4_health)
unregistersymbol(bl4_health_hook_site)
dealloc(bl4_health_hook_mem)
