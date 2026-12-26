[ENABLE]
aobscanmodule(ah_player_speed_hook_site,AtomicHeart-Win64-Shipping.exe,F3 0F 10 8B ?? ?? 00 00 EB ?? F3 0F 10 ?? ?? ?? ?? ?? 48 8B ?? 28 ?? 8B ?? F3 0F 59 ?? ?? ?? ?? 48 8B ?? FF 90)
assert(ah_player_speed_hook_site,F3 0F 10 8B ?? ?? 00 00)
alloc(ah_player_speed_hook_mem,0x1000,ah_player_speed_hook_site)
label(ah_player_speed_hook_return)
label(ah_player_speed_hook_saved)
label(ah_player_speed_hook_code)
label(ah_playerspeed)

ah_player_speed_hook_mem:
  db F3 0F 10 8B // movss xmm1,[rbx+s1]
  readmem(ah_player_speed_hook_site+0x4,4)
  push rax
  cmp dword ptr [ah_playerspeed],0x0
  je ah_player_speed_hook_code
  mov rax,ah_player
  mov rax,[rax]
  cmp rax,rbx
  je @f
  cmp rax,[rbx+0x20]
  jne ah_player_speed_hook_code
@@:
  mulss xmm1,[ah_playerspeed]

ah_player_speed_hook_code:
  pop rax
  jmp ah_player_speed_hook_return

align 0x10
ah_playerspeed:
  dd 0

ah_player_speed_hook_saved:
  readmem(ah_player_speed_hook_site,8)

ah_player_speed_hook_site:
  jmp ah_player_speed_hook_mem
  nop 0x3
ah_player_speed_hook_return:
registersymbol(ah_player_speed_hook_site)
registersymbol(ah_player_speed_hook_saved)
registersymbol(ah_playerspeed)

[DISABLE]
ah_player_speed_hook_site:
  readmem(ah_player_speed_hook_saved,8)
unregistersymbol(ah_playerspeed)
unregistersymbol(ah_player_speed_hook_saved)
unregistersymbol(ah_player_speed_hook_site)
dealloc(ah_player_speed_hook_mem)
