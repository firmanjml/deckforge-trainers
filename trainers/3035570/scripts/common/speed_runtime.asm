[ENABLE]
aobscanmodule(acm_speed_aobgamespeed,ACMirage.exe,80 BF B4 18 00 00 00 74 ?? 0F B6 ?? ?? ?? 00 00 C0 ?? 05 A8 01 74 ?? 48 8B)
assert(acm_speed_aobgamespeed,80 BF B4 18 00 00 00)
alloc(acm_speed_newmem,$1000,acm_speed_aobgamespeed)
label(acm_speed_code)
label(acm_speed_speed_applied)
label(acm_speed_return)
label(acm_game_speed)
registersymbol(acm_game_speed)

acm_speed_newmem:
  push rbx
  lea rbx,[rdi+0x18B4]
  cmp dword ptr [acm_game_speed],0
  je acm_speed_resetspeed
  mov dword ptr [acm_speed_speed_applied],1
  fld dword ptr [acm_game_speed]
  fstp dword ptr [rbx-20]
  mov byte ptr [rbx],1
  jmp acm_speed_code

acm_speed_resetspeed:
  cmp dword ptr [acm_speed_speed_applied],1
  jne acm_speed_code
  mov dword ptr [rbx-20],0x3F800000
  mov byte ptr [rbx],0
  mov dword ptr [acm_speed_speed_applied],0

acm_speed_code:
  cmp byte ptr [rbx],00
  pop rbx
  jmp acm_speed_return


acm_game_speed:
dd 0
acm_speed_speed_applied:
dd 0

acm_speed_aobgamespeed:
  jmp acm_speed_newmem
  nop 2
acm_speed_return:
registersymbol(acm_speed_aobgamespeed)

[DISABLE]
acm_speed_aobgamespeed:
  db 80 BF B4 18 00 00 00
unregistersymbol(acm_game_speed)
unregistersymbol(acm_speed_aobgamespeed)
dealloc(acm_speed_newmem)
