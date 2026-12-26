[ENABLE]
aobscanmodule(ah_player_stats_hook_site,AtomicHeart-Win64-Shipping.exe,41 0F 2F 80 24 01 00 00 0F 92)
assert(ah_player_stats_hook_site,41 0F 2F 80 24 01 00 00)
alloc(ah_player_stats_hook_mem,0x1000,ah_player_stats_hook_site)
label(ah_player_stats_hook_return)
label(ah_player_stats_hook_code)
label(ah_health)
label(ah_max_health)
label(ah_energy)

ah_player_stats_hook_mem:
  mov rcx,ah_player
  mov rcx,[rcx]
  cmp [r8+0x20],rcx
  jne ah_player_stats_hook_code
  mov ecx,[ah_max_health]
  cmp ecx,0x0
  jle @f
  mov [r8+0x40],ecx
  mov [r8+0x44],ecx
@@:
  cmp dword ptr [ah_health],0x1
  jne @f
  fld dword ptr [r8+0x44]
  db D8 C0 // fadd st(0),st(0)
  fst dword ptr [r8+0x50]
  fstp dword ptr [r8+0x54]
@@:
  cmp dword ptr [ah_energy],0x1
  jne ah_player_stats_hook_code
  mov ecx,0x497423F0
  mov [r8+0x130],ecx
  mov [r8+0x134],ecx

ah_player_stats_hook_code:
  comiss xmm0,[r8+0x124]
  jmp ah_player_stats_hook_return

align 0x10
ah_health:
  dd 0

ah_max_health:
  dd 0

ah_energy:
  dd 0

ah_player_stats_hook_site:
  jmp ah_player_stats_hook_mem
  nop 0x3
ah_player_stats_hook_return:
registersymbol(ah_player_stats_hook_site)
registersymbol(ah_health)
registersymbol(ah_max_health)
registersymbol(ah_energy)

[DISABLE]
ah_player_stats_hook_site:
  db 41 0F 2F 80 24 01 00 00
unregistersymbol(ah_energy)
unregistersymbol(ah_max_health)
unregistersymbol(ah_health)
unregistersymbol(ah_player_stats_hook_site)
dealloc(ah_player_stats_hook_mem)
