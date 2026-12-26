[ENABLE]
aobscanmodule(acbf_game_speed_alternate_site,ACBlackFlag.exe,80 BB ?? ?? 00 00 00 74 ?? F6 ?? ?? ?? 00 00 ?? 75 ?? ?? 85 ?? 74)
assert(acbf_game_speed_alternate_site,80 BB ?? ?? 00 00 00)
alloc(acbf_game_speed_alternate_mem,0x1000,acbf_game_speed_alternate_site)
label(acbf_game_speed_alternate_reset)
label(acbf_game_speed_alternate_code)
label(acbf_game_speed_alternate_return)
label(acbf_game_speed_alternate_saved)
label(acbf_game_speed_alternate_restore)
label(acbf_game_speed_alternate_value)

acbf_game_speed_alternate_mem:
  push rax
  db 48 8D 83 // lea rax,[object+custom speed flag offset]
  readmem(acbf_game_speed_alternate_site+0x2,4)
  cmp dword ptr [acbf_game_speed_alternate_value],0
  jle acbf_game_speed_alternate_reset
  mov dword ptr [acbf_game_speed_alternate_restore],0x7D0 // passes that put normal speed back
  fld dword ptr [acbf_game_speed_alternate_value]
  fstp dword ptr [rax-0x1C]
  mov byte ptr [rax],1
  jmp acbf_game_speed_alternate_code

acbf_game_speed_alternate_reset:
  cmp dword ptr [acbf_game_speed_alternate_restore],0
  jle acbf_game_speed_alternate_code
  dec dword ptr [acbf_game_speed_alternate_restore]
  mov dword ptr [rax-0x1C],0x3F800000 // 1.0
  mov byte ptr [rax],0

acbf_game_speed_alternate_code:
  pop rax
  readmem(acbf_game_speed_alternate_site,7)
  jmp acbf_game_speed_alternate_return

acbf_game_speed_alternate_saved:
  readmem(acbf_game_speed_alternate_site,7)

align 0x10
acbf_game_speed_alternate_restore:
  dd 0

acbf_game_speed_alternate_value:
  dd 0

acbf_game_speed_alternate_site:
  jmp acbf_game_speed_alternate_mem
  nop 0x2
acbf_game_speed_alternate_return:

registersymbol(acbf_game_speed_alternate_site)
registersymbol(acbf_game_speed_alternate_saved)
registersymbol(acbf_game_speed_alternate_value)

[DISABLE]
acbf_game_speed_alternate_site:
  readmem(acbf_game_speed_alternate_saved,7)

unregistersymbol(acbf_game_speed_alternate_value)
unregistersymbol(acbf_game_speed_alternate_saved)
unregistersymbol(acbf_game_speed_alternate_site)
dealloc(acbf_game_speed_alternate_mem)
