[ENABLE]
aobscanmodule(di2_player_speed_hook_site,DeadIsland-Win64-Shipping.exe,F3 0F 10 8B ?? ?? 00 00 EB ?? F3 0F 10 ?? ?? ?? ?? ?? ?? 8B ?? ?? ?? 8B ?? F3 0F 59 ?? ?? 8B ?? ?? 8B ?? FF 90)
assert(di2_player_speed_hook_site,F3 0F 10 8B ?? ?? 00 00)
alloc(di2_player_speed_hook_mem,0x1000,di2_player_speed_hook_site)
label(di2_player_speed_hook_return)
label(di2_player_speed_hook_saved)
label(di2_player_speed_hook_code)
label(di2_playerspeed)

di2_player_speed_hook_mem:
  movss xmm1,[rbx+0xC8]
  push rax
  cmp dword ptr [di2_playerspeed],0x0
  je di2_player_speed_hook_code
  mov rax,di2_player
  mov rax,[rax]
  cmp rax,rbx
  je @f
  cmp rax,[rbx+0x20]
  jne di2_player_speed_hook_code
@@:
  mulss xmm1,[di2_playerspeed]

di2_player_speed_hook_code:
  pop rax
  jmp di2_player_speed_hook_return

align 0x10
di2_playerspeed:
  dd 0

di2_player_speed_hook_saved:
  readmem(di2_player_speed_hook_site,8)

di2_player_speed_hook_site:
  jmp di2_player_speed_hook_mem
  nop 0x3
di2_player_speed_hook_return:
registersymbol(di2_player_speed_hook_site)
registersymbol(di2_player_speed_hook_saved)
registersymbol(di2_playerspeed)

[DISABLE]
di2_player_speed_hook_site:
  readmem(di2_player_speed_hook_saved,8)
unregistersymbol(di2_playerspeed)
unregistersymbol(di2_player_speed_hook_saved)
unregistersymbol(di2_player_speed_hook_site)
dealloc(di2_player_speed_hook_mem)
