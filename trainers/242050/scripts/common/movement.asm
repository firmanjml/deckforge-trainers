[ENABLE]
aobscanmodule(ac4_movement_site,AC4BFSP.exe,F3 0F 10 86 38 04 00 00 ?? 8B ?? F3 0F 11)
assert(ac4_movement_site,F3 0F 10 86 38 04 00 00)
alloc(ac4_movement_mem,0x1000,ac4_movement_site)
label(ac4_movement_return)
label(ac4_player_movement)

ac4_movement_mem:
  mov dword ptr [ac4_player_movement],esi
  movss xmm0,dword ptr [esi+0x438]
  jmp ac4_movement_return

align 0x10
ac4_player_movement:
  dd 0

ac4_movement_site:
  jmp ac4_movement_mem
  nop 0x3
ac4_movement_return:

registersymbol(ac4_movement_site)
registersymbol(ac4_player_movement)

[DISABLE]
ac4_movement_site:
  db F3 0F 10 86 38 04 00 00

unregistersymbol(ac4_player_movement)
unregistersymbol(ac4_movement_site)
dealloc(ac4_movement_mem)
