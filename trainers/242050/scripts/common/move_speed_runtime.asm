[ENABLE]
aobscanmodule(ac4_move_speed_runtime_site,AC4BFSP.exe,8B 40 24 8B 40 4C ?? ?? ?? ?? ?? 3B ?? 0F 84 ?? ?? 00 00 8B ?? 8B)
assert(ac4_move_speed_runtime_site,8B 40 24 8B 40 4C)
alloc(ac4_move_speed_runtime_mem,0x1000,ac4_move_speed_runtime_site)
label(ac4_move_speed_runtime_at_2b)
label(ac4_move_speed_runtime_at_37)
label(ac4_move_speed_runtime_return)
label(ac4_move_speed)
label(ac4_move_speed_applied)

ac4_move_speed_runtime_mem:
  mov eax,dword ptr [eax+0x24]
  cmp dword ptr [ac4_move_speed],0
  jg ac4_move_speed_runtime_at_2b
  cmp dword ptr [ac4_move_speed_applied],0
  je ac4_move_speed_runtime_at_37
  cmp dword ptr [ac4_move_speed],0
  jg ac4_move_speed_runtime_at_2b
  mov dword ptr [eax+0x100],0x3f800000
  mov dword ptr [ac4_move_speed_applied],0
  jmp ac4_move_speed_runtime_at_37

ac4_move_speed_runtime_at_2b:
  mov dword ptr [ac4_move_speed_applied],1
  fld dword ptr [ac4_move_speed]
  fstp dword ptr [eax+0x100]

ac4_move_speed_runtime_at_37:
  mov eax,dword ptr [eax+0x4c]
  jmp ac4_move_speed_runtime_return

align 0x10
ac4_move_speed:
  dd 0

ac4_move_speed_applied:
  dd 0

ac4_move_speed_runtime_site:
  jmp ac4_move_speed_runtime_mem
  nop 0x1
ac4_move_speed_runtime_return:

registersymbol(ac4_move_speed_runtime_site)
registersymbol(ac4_move_speed)
registersymbol(ac4_move_speed_applied)

[DISABLE]
ac4_move_speed_runtime_site:
  db 8B 40 24 8B 40 4C

unregistersymbol(ac4_move_speed_applied)
unregistersymbol(ac4_move_speed)
unregistersymbol(ac4_move_speed_runtime_site)
dealloc(ac4_move_speed_runtime_mem)
