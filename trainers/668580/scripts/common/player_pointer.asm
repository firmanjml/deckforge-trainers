[ENABLE]
aobscanmodule(ah_player_pointer_hook_site,AtomicHeart-Win64-Shipping.exe,45 8D 66 01 4D 85 FF 75 ?? ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 0F 84 ?? ?? 00 00)
assert(ah_player_pointer_hook_site,45 8D 66 01 4D 85 FF)
alloc(ah_player_pointer_hook_mem,0x1000,ah_player_pointer_hook_site)
label(ah_player_pointer_hook_return)
label(ah_player_pointer_hook_code)
label(ah_player)

ah_player_pointer_hook_mem:
  mov [ah_player],r15

ah_player_pointer_hook_code:
  lea r12d,[r14+0x1]
  test r15,r15
  jmp ah_player_pointer_hook_return

align 0x10
ah_player:
  dq 0

ah_player_pointer_hook_site:
  jmp ah_player_pointer_hook_mem
  nop 0x2
ah_player_pointer_hook_return:
registersymbol(ah_player_pointer_hook_site)
registersymbol(ah_player)

[DISABLE]
ah_player_pointer_hook_site:
  db 45 8D 66 01 4D 85 FF
unregistersymbol(ah_player)
unregistersymbol(ah_player_pointer_hook_site)
dealloc(ah_player_pointer_hook_mem)
