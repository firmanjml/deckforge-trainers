[ENABLE]
aobscanmodule(bl4_player_pointer_hook_site,Borderlands4.exe,48 3B 86 ?? ?? 00 00 74 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 0F 28 ?? ?? FF ?? ?? ?? 00 00 83 ?? ?? 0F)
assert(bl4_player_pointer_hook_site,48 3B 86 ?? ?? 00 00)
alloc(bl4_player_pointer_hook_mem,0x1000,bl4_player_pointer_hook_site)
label(bl4_player_pointer_hook_return)
label(bl4_player_pointer_hook_saved)
label(bl4_player_pointer_hook_code)
label(bl4_player)

bl4_player_pointer_hook_mem:
  push rdx
  db 48 8B 96 // mov rdx,[rsi+s1]
  readmem(bl4_player_pointer_hook_site+0x3,4)
  mov [bl4_player],rdx

bl4_player_pointer_hook_code:
  cmp rax,rdx
  pop rdx
  jmp bl4_player_pointer_hook_return

align 0x10
bl4_player:
  dq 0

bl4_player_pointer_hook_saved:
  readmem(bl4_player_pointer_hook_site,7)

bl4_player_pointer_hook_site:
  jmp bl4_player_pointer_hook_mem
  nop 0x2
bl4_player_pointer_hook_return:
registersymbol(bl4_player_pointer_hook_site)
registersymbol(bl4_player_pointer_hook_saved)
registersymbol(bl4_player)

[DISABLE]
bl4_player_pointer_hook_site:
  readmem(bl4_player_pointer_hook_saved,7)
unregistersymbol(bl4_player)
unregistersymbol(bl4_player_pointer_hook_saved)
unregistersymbol(bl4_player_pointer_hook_site)
dealloc(bl4_player_pointer_hook_mem)
