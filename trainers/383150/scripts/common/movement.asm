[ENABLE]
aobscanmodule(di_movement_site,engine_x64_rwdi.dll,F3 0F 59 83 D8 00 00 00 F3 0F 59 8B DC 00 00 00 F3 0F 59 93 E0 00 00 00 F3 0F 58)
assert(di_movement_site,F3 0F 59 83 D8 00 00 00)
alloc(di_movement_mem,0x1000,di_movement_site)
label(di_movement_at_2b)
label(di_movement_at_3a)
label(di_movement_return)
label(di_player_speed)
label(di_freeze_enemies)

di_movement_mem:
  push rax
  mov rax,qword ptr [di_position_object]
  cmp rax,rbx
  jne di_movement_at_2b
  cmp dword ptr [di_player_speed],0
  je di_movement_at_3a
  mulss xmm0,dword ptr [di_player_speed]
  mulss xmm2,dword ptr [di_player_speed]
  jmp di_movement_at_3a

di_movement_at_2b:
  cmp dword ptr [di_freeze_enemies],1
  jne di_movement_at_3a
  xorps xmm0,xmm0
  xorps xmm2,xmm2

di_movement_at_3a:
  pop rax
  mulss xmm0,dword ptr [rbx+0xd8]
  jmp di_movement_return

align 0x10
di_player_speed:
  dd 0

di_freeze_enemies:
  dd 0

di_movement_site:
  jmp di_movement_mem
  nop 0x3
di_movement_return:

registersymbol(di_movement_site)
registersymbol(di_player_speed)
registersymbol(di_freeze_enemies)

[DISABLE]
di_movement_site:
  db F3 0F 59 83 D8 00 00 00

unregistersymbol(di_freeze_enemies)
unregistersymbol(di_player_speed)
unregistersymbol(di_movement_site)
dealloc(di_movement_mem)
