[ENABLE]
aobscanmodule(bmw_move_speed_alternate_site,b1-Win64-Shipping.exe,48 8D 4C 24 ?? 48 8B 03 F2 0F 10 ?? ?? ?? ?? ?? ?? 0F 28)
assert(bmw_move_speed_alternate_site,48 8D 4C 24 ??)
alloc(bmw_move_speed_alternate_mem,0x1000,bmw_move_speed_alternate_site)
label(bmw_move_speed_alternate_code)
label(bmw_move_speed_alternate_return)
label(bmw_move_speed_alternate_saved)
label(bmw_move_speed_alternate_factor)

bmw_move_speed_alternate_mem:
  cmp dword ptr [bmw_move_speed_alternate_factor],0
  jle bmw_move_speed_alternate_code
  mov rax,[bmw_player]
  cmp [rbx+0x20],rax
  jne bmw_move_speed_alternate_code
  mulss xmm0,dword ptr [bmw_move_speed_alternate_factor]

bmw_move_speed_alternate_code:
  readmem(bmw_move_speed_alternate_site,5)
  jmp bmw_move_speed_alternate_return

bmw_move_speed_alternate_saved:
  readmem(bmw_move_speed_alternate_site,5)

align 0x10
bmw_move_speed_alternate_factor:
  dd 0

bmw_move_speed_alternate_site:
  jmp bmw_move_speed_alternate_mem
bmw_move_speed_alternate_return:

registersymbol(bmw_move_speed_alternate_site)
registersymbol(bmw_move_speed_alternate_saved)
registersymbol(bmw_move_speed_alternate_factor)

[DISABLE]
bmw_move_speed_alternate_site:
  readmem(bmw_move_speed_alternate_saved,5)

unregistersymbol(bmw_move_speed_alternate_factor)
unregistersymbol(bmw_move_speed_alternate_saved)
unregistersymbol(bmw_move_speed_alternate_site)
dealloc(bmw_move_speed_alternate_mem)
