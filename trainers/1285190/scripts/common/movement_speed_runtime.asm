[ENABLE]
aobscanmodule(bl4_movement_speed_hook_scan,Borderlands4.exe,73 ?? ?? 83 ?? ?? ?? 00 00 00 74 ?? F3 0F 59 BE ?? ?? 00 00)
aobscanregion(bl4_movement_speed_hook_site,bl4_movement_speed_hook_scan+0xC,bl4_movement_speed_hook_scan+0x13,F3 0F 59 BE ?? ?? 00 00)
assert(bl4_movement_speed_hook_site,F3 0F 59 BE ?? ?? 00 00)
alloc(bl4_movement_speed_hook_mem,0x1000,bl4_movement_speed_hook_site)
label(bl4_movement_speed_hook_return)
label(bl4_movement_speed_hook_saved)
label(bl4_movement_speed_hook_set_speed)
label(bl4_movement_speed_hook_code)
label(bl4_movespeed)
label(bl4_movement_speed_hook_speed_changed)

bl4_movement_speed_hook_mem:
  push rax
  mov rax,[bl4_player]
  cmp [rsi+0x20],rax
  pop rax
  jne bl4_movement_speed_hook_code
  cmp dword ptr [bl4_movespeed],0x0
  jne bl4_movement_speed_hook_set_speed
  cmp dword ptr [bl4_movement_speed_hook_speed_changed],0x0
  je bl4_movement_speed_hook_code
  mov dword ptr [bl4_movement_speed_hook_speed_changed],0x0
  db C7 86 // mov [rsi+s1],0x3F800000
  readmem(bl4_movement_speed_hook_scan+0x10,4)
  db 00 00 80 3F
  jmp bl4_movement_speed_hook_code

bl4_movement_speed_hook_set_speed:
  mov dword ptr [bl4_movement_speed_hook_speed_changed],0x1
  fld dword ptr [bl4_movespeed]
  db D9 9E // fstp [rsi+s1]
  readmem(bl4_movement_speed_hook_scan+0x10,4)

bl4_movement_speed_hook_code:
  db F3 0F 59 BE // mulss xmm7,[rsi+s1]
  readmem(bl4_movement_speed_hook_scan+0x10,4)
  jmp bl4_movement_speed_hook_return

align 0x10
bl4_movespeed:
  dd 0

bl4_movement_speed_hook_speed_changed:
  dd 0

bl4_movement_speed_hook_saved:
  readmem(bl4_movement_speed_hook_site,8)

bl4_movement_speed_hook_site:
  jmp bl4_movement_speed_hook_mem
  nop 0x3
bl4_movement_speed_hook_return:
registersymbol(bl4_movement_speed_hook_site)
registersymbol(bl4_movement_speed_hook_saved)
registersymbol(bl4_movespeed)

[DISABLE]
bl4_movement_speed_hook_site:
  readmem(bl4_movement_speed_hook_saved,8)
unregistersymbol(bl4_movespeed)
unregistersymbol(bl4_movement_speed_hook_saved)
unregistersymbol(bl4_movement_speed_hook_site)
dealloc(bl4_movement_speed_hook_mem)
