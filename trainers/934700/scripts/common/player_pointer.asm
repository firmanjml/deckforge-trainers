[ENABLE]
aobscanmodule(di2_player_pointer_hook_site,DeadIsland-Win64-Shipping.exe,48 8B 81 ?? ?? 00 00 48 85 C0 75 ?? 48 8B ?? ?? ?? 00 00 C3)
assert(di2_player_pointer_hook_site,48 8B 81 ?? ?? 00 00)
alloc(di2_player_pointer_hook_mem,0x1000,di2_player_pointer_hook_site)
label(di2_player_pointer_hook_return)
label(di2_player_pointer_hook_saved)
label(di2_player_pointer_hook_code)
label(di2_player)

di2_player_pointer_hook_mem:

di2_player_pointer_hook_code:
  db 48 8B 81 // mov rax,[rcx+s1]
  readmem(di2_player_pointer_hook_site+0x3,4)
  mov [di2_player],rax
  jmp di2_player_pointer_hook_return

align 0x10
di2_player:
  dq 0

di2_player_pointer_hook_saved:
  readmem(di2_player_pointer_hook_site,7)

di2_player_pointer_hook_site:
  jmp di2_player_pointer_hook_mem
  nop 0x2
di2_player_pointer_hook_return:
registersymbol(di2_player_pointer_hook_site)
registersymbol(di2_player_pointer_hook_saved)
registersymbol(di2_player)

[DISABLE]
di2_player_pointer_hook_site:
  readmem(di2_player_pointer_hook_saved,7)
unregistersymbol(di2_player)
unregistersymbol(di2_player_pointer_hook_saved)
unregistersymbol(di2_player_pointer_hook_site)
dealloc(di2_player_pointer_hook_mem)
