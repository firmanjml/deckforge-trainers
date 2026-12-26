[ENABLE]
aobscanmodule(sd_god_mode_hook_site,SDHDShip.exe,45 33 F6 44 38 73 78 0F 85 ?? ?? 00 00 ?? ?? ?? ?? 75 ?? 48 8D 4B C0 E8)
assert(sd_god_mode_hook_site,45 33 F6 44 38 73 78)
alloc(sd_god_mode_hook_mem,0x1000,sd_god_mode_hook_site)
label(sd_god_mode_hook_return)
label(sd_god_mode_hook_code)
label(sd_god_mode_hook_skipcode)
label(sd_godmode)

sd_god_mode_hook_mem:
  xor r14d,r14d
  cmp [rbx+0x78],r14b
  jne sd_god_mode_hook_skipcode
  cmp dword ptr [sd_godmode],0x1
  jne sd_god_mode_hook_code
  push rax
  mov rax,[sd_player_ptr]
  cmp rax,[rbx-0x18]
  pop rax
  jne sd_god_mode_hook_code
  mov byte ptr [rbx+0x78],0x1

sd_god_mode_hook_code:
  cmp [rbx+0x78],r14b

sd_god_mode_hook_skipcode:
  jmp sd_god_mode_hook_return

align 0x10
sd_godmode:
  dd 0

sd_god_mode_hook_site:
  jmp sd_god_mode_hook_mem
  nop 0x2
sd_god_mode_hook_return:
registersymbol(sd_god_mode_hook_site)
registersymbol(sd_godmode)

[DISABLE]
sd_god_mode_hook_site:
  db 45 33 F6 44 38 73 78
unregistersymbol(sd_godmode)
unregistersymbol(sd_god_mode_hook_site)
dealloc(sd_god_mode_hook_mem)
