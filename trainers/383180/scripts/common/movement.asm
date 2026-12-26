[ENABLE]
aobscanmodule(dir_movement_site,engine_x64_rwdi.dll,F3 0F 59 83 D8 00 00 00 F3 0F 59 8B DC 00 00 00 F3 0F 59 93 E0 00 00 00 F3 0F 58)
assert(dir_movement_site,F3 0F 59 83 D8 00 00 00)
alloc(dir_movement_mem,0x1000,dir_movement_site)
label(dir_movement_at_2b)
label(dir_movement_at_3a)
label(dir_movement_return)
label(dir_player_speed)
label(dir_freeze_enemies)

dir_movement_mem:
  push rax
  mov rax,qword ptr [dir_position_object]
  cmp rax,rbx
  jne dir_movement_at_2b
  cmp dword ptr [dir_player_speed],0
  je dir_movement_at_3a
  mulss xmm0,dword ptr [dir_player_speed]
  mulss xmm2,dword ptr [dir_player_speed]
  jmp dir_movement_at_3a

dir_movement_at_2b:
  cmp dword ptr [dir_freeze_enemies],1
  jne dir_movement_at_3a
  xorps xmm0,xmm0
  xorps xmm2,xmm2

dir_movement_at_3a:
  pop rax
  mulss xmm0,dword ptr [rbx+0xd8]
  jmp dir_movement_return

align 0x10
dir_player_speed:
  dd 0

dir_freeze_enemies:
  dd 0

dir_movement_site:
  jmp dir_movement_mem
  nop 0x3
dir_movement_return:

registersymbol(dir_movement_site)
registersymbol(dir_player_speed)
registersymbol(dir_freeze_enemies)

[DISABLE]
dir_movement_site:
  db F3 0F 59 83 D8 00 00 00

unregistersymbol(dir_freeze_enemies)
unregistersymbol(dir_player_speed)
unregistersymbol(dir_movement_site)
dealloc(dir_movement_mem)
