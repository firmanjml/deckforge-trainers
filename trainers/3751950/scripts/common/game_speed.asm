[ENABLE]
aobscanmodule(acbf_game_speed_site,ACBlackFlag.exe,80 BF ?? ?? 00 00 00 74 ?? F6 ?? ?? ?? 00 00 ?? 75 ?? ?? 85 ?? 74)
assert(acbf_game_speed_site,80 BF ?? ?? 00 00 00)
alloc(acbf_game_speed_mem,0x1000,acbf_game_speed_site)
label(acbf_game_speed_reset)
label(acbf_game_speed_code)
label(acbf_game_speed_return)
label(acbf_game_speed_saved)
label(acbf_game_speed_restore)
label(acbf_game_speed_value)

acbf_game_speed_mem:
  push rax
  db 48 8D 87 // lea rax,[object+custom speed flag offset]
  readmem(acbf_game_speed_site+0x2,4)
  cmp dword ptr [acbf_game_speed_value],0
  jle acbf_game_speed_reset
  mov dword ptr [acbf_game_speed_restore],0x7D0 // passes that put normal speed back
  fld dword ptr [acbf_game_speed_value]
  fstp dword ptr [rax-0x1C]
  mov byte ptr [rax],1
  jmp acbf_game_speed_code

acbf_game_speed_reset:
  cmp dword ptr [acbf_game_speed_restore],0
  jle acbf_game_speed_code
  dec dword ptr [acbf_game_speed_restore]
  mov dword ptr [rax-0x1C],0x3F800000 // 1.0
  mov byte ptr [rax],0

acbf_game_speed_code:
  pop rax
  readmem(acbf_game_speed_site,7)
  jmp acbf_game_speed_return

acbf_game_speed_saved:
  readmem(acbf_game_speed_site,7)

align 0x10
acbf_game_speed_restore:
  dd 0

acbf_game_speed_value:
  dd 0

acbf_game_speed_site:
  jmp acbf_game_speed_mem
  nop 0x2
acbf_game_speed_return:

registersymbol(acbf_game_speed_site)
registersymbol(acbf_game_speed_saved)
registersymbol(acbf_game_speed_value)

[DISABLE]
acbf_game_speed_site:
  readmem(acbf_game_speed_saved,7)

unregistersymbol(acbf_game_speed_value)
unregistersymbol(acbf_game_speed_saved)
unregistersymbol(acbf_game_speed_site)
dealloc(acbf_game_speed_mem)
