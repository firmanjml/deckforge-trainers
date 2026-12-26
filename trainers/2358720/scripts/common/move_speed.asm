[ENABLE]
aobscanmodule(bmw_move_speed_scan,b1-Win64-Shipping.exe,0F 28 ?? FF 90 ?? ?? 00 00 0F 10 ?? ?? ?? ?? ?? 48 8B 03 ?? 8D ?? 24)
aobscanregion(bmw_move_speed_site,bmw_move_speed_scan+0x3,bmw_move_speed_scan+0x8,FF 90 ?? ?? 00 00)
assert(bmw_move_speed_site,FF 90 ?? ?? 00 00)
alloc(bmw_move_speed_mem,0x1000,bmw_move_speed_site)
label(bmw_move_speed_end)
label(bmw_move_speed_return)
label(bmw_move_speed_saved)
label(bmw_move_speed_factor)

bmw_move_speed_mem:
  readmem(bmw_move_speed_site,6)
  cmp dword ptr [bmw_move_speed_factor],0
  jle bmw_move_speed_end
  mov rax,[bmw_player]
  cmp [rbx+0x20],rax
  jne bmw_move_speed_end
  mulss xmm0,dword ptr [bmw_move_speed_factor]

bmw_move_speed_end:
  jmp bmw_move_speed_return

bmw_move_speed_saved:
  readmem(bmw_move_speed_site,6)

align 0x10
bmw_move_speed_factor:
  dd 0

bmw_move_speed_site:
  jmp bmw_move_speed_mem
  nop 0x1
bmw_move_speed_return:

registersymbol(bmw_move_speed_site)
registersymbol(bmw_move_speed_saved)
registersymbol(bmw_move_speed_factor)

[DISABLE]
bmw_move_speed_site:
  readmem(bmw_move_speed_saved,6)

unregistersymbol(bmw_move_speed_factor)
unregistersymbol(bmw_move_speed_saved)
unregistersymbol(bmw_move_speed_site)
dealloc(bmw_move_speed_mem)
