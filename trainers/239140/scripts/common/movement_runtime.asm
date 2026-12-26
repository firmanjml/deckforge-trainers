[ENABLE]
aobscanmodule(dl1_movement_site,engine_x64_rwdi.dll,F3 0F 58 8B C0 00 00 00 F3 0F 59 D6 F3 0F 58 83 BC 00 00 00 F3 0F 58 93 C4 00 00 00)
assert(dl1_movement_site,F3 0F 58 8B C0 00 00 00 F3 0F 59 D6)
alloc(dl1_movement_mem,0x1000,dl1_movement_site)
label(dl1_movement_return)
label(dl1_movement_enemies)
label(dl1_movement_code)
label(dl1_super_speed)
label(dl1_super_jump)
label(dl1_slow_enemies)
label(dl1_freeze_enemies)
label(dl1_movement_zero)
label(dl1_speed_multiplier)
label(dl1_jump_multiplier)
label(dl1_slow_multiplier)

dl1_movement_mem:
  mulss xmm2,xmm6
  push rax
  mov rax,dl1_player_entity
  mov rax,[rax]
  test rax,rax
  je dl1_movement_code
  cmp rax,rbx
  jne dl1_movement_enemies
  cmp dword ptr [dl1_super_speed],0x1
  jne @f
  mulss xmm0,[dl1_speed_multiplier]
  mulss xmm2,[dl1_speed_multiplier]
@@:
  cmp dword ptr [dl1_super_jump],0x1
  jne dl1_movement_code
  comiss xmm1,[dl1_movement_zero]
  jbe dl1_movement_code
  mulss xmm1,[dl1_jump_multiplier]
  jmp dl1_movement_code

dl1_movement_enemies:
  cmp dword ptr [dl1_slow_enemies],0x1
  jne @f
  mulss xmm0,[dl1_slow_multiplier]
  mulss xmm2,[dl1_slow_multiplier]
@@:
  cmp dword ptr [dl1_freeze_enemies],0x1
  jne dl1_movement_code
  xorps xmm0,xmm0
  xorps xmm2,xmm2

dl1_movement_code:
  pop rax
  addss xmm1,[rbx+0xC0]
  jmp dl1_movement_return

align 0x10
dl1_super_speed:
  dd 0

dl1_super_jump:
  dd 0

dl1_slow_enemies:
  dd 0

dl1_freeze_enemies:
  dd 0

dl1_movement_zero:
  dd 0

dl1_speed_multiplier:
  dd (float)3

dl1_jump_multiplier:
  dd (float)6.4

dl1_slow_multiplier:
  dd (float)0.45

dl1_movement_site:
  jmp dl1_movement_mem
  nop 0x7
dl1_movement_return:

registersymbol(dl1_movement_site)
registersymbol(dl1_super_speed)
registersymbol(dl1_super_jump)
registersymbol(dl1_slow_enemies)
registersymbol(dl1_freeze_enemies)

[DISABLE]
dl1_movement_site:
  db F3 0F 58 8B C0 00 00 00 F3 0F 59 D6

unregistersymbol(dl1_freeze_enemies)
unregistersymbol(dl1_slow_enemies)
unregistersymbol(dl1_super_jump)
unregistersymbol(dl1_super_speed)
unregistersymbol(dl1_movement_site)
dealloc(dl1_movement_mem)
