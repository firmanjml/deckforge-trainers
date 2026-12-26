[ENABLE]
aobscanmodule(di2_movement_speed_hook_site,DeadIsland-Win64-Shipping.exe,0F 28 D8 48 8B 03 ?? 0F 28 ?? ?? ?? 0F 10)
assert(di2_movement_speed_hook_site,0F 28 D8 48 8B 03)
alloc(di2_movement_speed_hook_mem,0x1000,di2_movement_speed_hook_site)
label(di2_movement_speed_hook_return)
label(di2_movement_speed_hook_code)
label(di2_speed)

di2_movement_speed_hook_mem:
  cmp dword ptr [di2_speed],0x0
  je di2_movement_speed_hook_code
  mov rax,di2_player
  mov rax,[rax]
  cmp [rbx+0x20],rax
  jne di2_movement_speed_hook_code
  mulss xmm0,[di2_speed]

di2_movement_speed_hook_code:
  movaps xmm3,xmm0
  mov rax,[rbx]
  jmp di2_movement_speed_hook_return

align 0x10
di2_speed:
  dd 0

di2_movement_speed_hook_site:
  jmp di2_movement_speed_hook_mem
  nop 0x1
di2_movement_speed_hook_return:
registersymbol(di2_movement_speed_hook_site)
registersymbol(di2_speed)

[DISABLE]
di2_movement_speed_hook_site:
  db 0F 28 D8 48 8B 03
unregistersymbol(di2_speed)
unregistersymbol(di2_movement_speed_hook_site)
dealloc(di2_movement_speed_hook_mem)
