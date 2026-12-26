[ENABLE]
aobscanmodule(di2_god_mode_hook_site,DeadIsland-Win64-Shipping.exe,4C 8B F8 48 85 C0 0F 84 ?? ?? 00 00 F6 40 ?? 20 0F 84 ?? ?? 00 00 8B ?? 0C 3B ?? ?? ?? ?? ?? 7D)
assert(di2_god_mode_hook_site,4C 8B F8 48 85 C0)
alloc(di2_god_mode_hook_mem,0x1000,di2_god_mode_hook_site)
label(di2_god_mode_hook_return)
label(di2_god_mode_hook_code)
label(di2_god_mode_hook_skipcode)
label(di2_godmode)

di2_god_mode_hook_mem:
  cmp dword ptr [di2_godmode],0x1
  jne di2_god_mode_hook_code
  mov r15,di2_player
  cmp [r15],rax
  je di2_god_mode_hook_skipcode

di2_god_mode_hook_code:
  mov r15,rax
  test rax,rax

di2_god_mode_hook_skipcode:
  jmp di2_god_mode_hook_return

align 0x10
di2_godmode:
  dd 0

di2_god_mode_hook_site:
  jmp di2_god_mode_hook_mem
  nop 0x1
di2_god_mode_hook_return:
registersymbol(di2_god_mode_hook_site)
registersymbol(di2_godmode)

[DISABLE]
di2_god_mode_hook_site:
  db 4C 8B F8 48 85 C0
unregistersymbol(di2_godmode)
unregistersymbol(di2_god_mode_hook_site)
dealloc(di2_god_mode_hook_mem)
