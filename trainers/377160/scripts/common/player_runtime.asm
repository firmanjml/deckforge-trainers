[ENABLE]
aobscanmodule(fo4_player_hook_site,Fallout4.exe,48 8B 43 58 48 8D 4B 58 FF ?? ?? 48 8B ?? ?? ?? 8D)
aobscanmodule(fo4_player_hook_aobhpoffsetcheck,Fallout4.exe,75 ?? 48 8D 83 ?? ?? 00 00 48 8B 5C 24 ?? 48 83 C4 ?? 5F C3 E8)
assert(fo4_player_hook_site,48 8B 43 58 48 8D 4B 58)
alloc(fo4_player_hook_mem,0x1000,fo4_player_hook_site)
label(fo4_player_hook_return)
label(fo4_player_hook_code)
label(fo4_hp)
label(fo4_ap)
label(fo4_radiation)
label(fo4_player)
label(fo4_health_pointer)

fo4_player_hook_mem:
  db 48 8D 83 // lea rax,[rbx+sr1]
  readmem(fo4_player_hook_aobhpoffsetcheck+0x5,4)
  mov [fo4_player],rbx
  lea rcx,[rax+0x8]
  mov [fo4_health_pointer],rcx
  cmp dword ptr [fo4_hp],0x1
  jne @f
  mov dword ptr [rax+0x8],0x0
@@:
  cmp dword ptr [fo4_ap],0x1
  jne @f
  mov dword ptr [rax+0x14],0x0
@@:
  cmp dword ptr [fo4_radiation],0x1
  jne fo4_player_hook_code
  mov dword ptr [rax+0x2C],0x0

fo4_player_hook_code:
  mov rax,[rbx+0x58]
  lea rcx,[rbx+0x58]
  jmp fo4_player_hook_return

align 0x10
fo4_hp:
  dd 0

fo4_ap:
  dd 0

fo4_radiation:
  dd 0

align 0x10
fo4_player:
  dq 0

fo4_health_pointer:
  dq 0

fo4_player_hook_site:
  jmp fo4_player_hook_mem
  nop 0x3
fo4_player_hook_return:
registersymbol(fo4_player_hook_site)
registersymbol(fo4_hp)
registersymbol(fo4_ap)
registersymbol(fo4_radiation)
registersymbol(fo4_player)
registersymbol(fo4_health_pointer)

[DISABLE]
fo4_player_hook_site:
  db 48 8B 43 58 48 8D 4B 58
unregistersymbol(fo4_health_pointer)
unregistersymbol(fo4_player)
unregistersymbol(fo4_radiation)
unregistersymbol(fo4_ap)
unregistersymbol(fo4_hp)
unregistersymbol(fo4_player_hook_site)
dealloc(fo4_player_hook_mem)
