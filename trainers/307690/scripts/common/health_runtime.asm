[ENABLE]
aobscanmodule(sd_health_hook_site,SDHDShip.exe,F3 0F 10 73 54 EB ?? F3 0F 10 ?? ?? ?? ?? ?? F3 0F 10 ?? ?? ?? ?? ?? 0F 2E)
assert(sd_health_hook_site,F3 0F 10 73 54)
alloc(sd_health_hook_mem,0x1000,sd_health_hook_site)
label(sd_health_hook_return)
label(sd_health_hook_code)
label(sd_hp)
label(sd_player_ptr)
label(sd_hp_ptr)

sd_health_hook_mem:
  push rax
  mov rax,[rbx+0x28]
  mov [sd_player_ptr],rax
  pop rax
  mov [sd_hp_ptr],rbx
  cmp dword ptr [sd_hp],0x1
  jne sd_health_hook_code
  mov dword ptr [rbx+0x54],0x4B18967F

sd_health_hook_code:
  movss xmm6,[rbx+0x54]
  jmp sd_health_hook_return

align 0x10
sd_hp:
  dd 0

align 0x10
sd_player_ptr:
  dq 0

sd_hp_ptr:
  dq 0

sd_health_hook_site:
  jmp sd_health_hook_mem
sd_health_hook_return:
registersymbol(sd_health_hook_site)
registersymbol(sd_hp)
registersymbol(sd_hp_ptr)
registersymbol(sd_player_ptr)

[DISABLE]
sd_health_hook_site:
  db F3 0F 10 73 54
unregistersymbol(sd_player_ptr)
unregistersymbol(sd_hp_ptr)
unregistersymbol(sd_hp)
unregistersymbol(sd_health_hook_site)
dealloc(sd_health_hook_mem)
