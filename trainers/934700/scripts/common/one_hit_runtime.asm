[ENABLE]
aobscanmodule(di2_one_hit_hook_site,DeadIsland-Win64-Shipping.exe,48 8B F1 44 0F 28 C2 80 ?? ?? ?? 00 00 03 0F 85 ?? ?? 00 00)
assert(di2_one_hit_hook_site,48 8B F1 44 0F 28 C2)
alloc(di2_one_hit_hook_mem,0x1000,di2_one_hit_hook_site)
label(di2_one_hit_hook_return)
label(di2_one_hit_hook_code)

di2_one_hit_hook_mem:
  mov rsi,di2_dmg
  cmp dword ptr [rsi],0x1
  jne di2_one_hit_hook_code
  mov rsi,di2_player
  mov rsi,[rsi]
  cmp rsi,rcx
  je di2_one_hit_hook_code
  cmp rsi,[rcx+0x20]
  je di2_one_hit_hook_code
  mov esi,0x47C35000
  movd xmm2,esi

di2_one_hit_hook_code:
  mov rsi,rcx
  movaps xmm8,xmm2
  jmp di2_one_hit_hook_return

di2_one_hit_hook_site:
  jmp di2_one_hit_hook_mem
  nop 0x2
di2_one_hit_hook_return:
registersymbol(di2_one_hit_hook_site)

[DISABLE]
di2_one_hit_hook_site:
  db 48 8B F1 44 0F 28 C2
unregistersymbol(di2_one_hit_hook_site)
dealloc(di2_one_hit_hook_mem)
