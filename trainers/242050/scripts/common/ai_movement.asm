[ENABLE]
aobscanmodule(ac4_ai_movement_site,AC4BFSP.exe,F3 0F 10 81 38 04 00 00 0F 57 C9 0F 2F C8 73)
assert(ac4_ai_movement_site,F3 0F 10 81 38 04 00 00)
alloc(ac4_ai_movement_mem,0x1000,ac4_ai_movement_site)
label(ac4_ai_movement_at_1c)
label(ac4_ai_movement_return)
label(ac4_slow_ai)

ac4_ai_movement_mem:
  cmp dword ptr [ac4_player_movement],ecx
  je ac4_ai_movement_at_1c
  cmp dword ptr [ac4_slow_ai],1
  jne ac4_ai_movement_at_1c
  xorps xmm0,xmm0
  movss dword ptr [ecx+0x438],xmm0

ac4_ai_movement_at_1c:
  movss xmm0,dword ptr [ecx+0x438]
  jmp ac4_ai_movement_return

align 0x10
ac4_slow_ai:
  dd 0

ac4_ai_movement_site:
  jmp ac4_ai_movement_mem
  nop 0x3
ac4_ai_movement_return:

registersymbol(ac4_ai_movement_site)
registersymbol(ac4_slow_ai)

[DISABLE]
ac4_ai_movement_site:
  db F3 0F 10 81 38 04 00 00

unregistersymbol(ac4_slow_ai)
unregistersymbol(ac4_ai_movement_site)
dealloc(ac4_ai_movement_mem)
