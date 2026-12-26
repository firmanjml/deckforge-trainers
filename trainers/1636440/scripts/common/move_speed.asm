[ENABLE]
aobscanmodule(sht_move_speed_site,Townfall-Win64-Shipping.exe,48 8D 4C 24 ?? 48 8B 03 F2 0F 10 ?? ?? ?? ?? ?? ?? 0F 28)
assert(sht_move_speed_site,48 8D 4C 24 ??)
alloc(sht_move_speed_mem,0x1000,sht_move_speed_site)
label(sht_move_speed_code)
label(sht_move_speed_return)
label(sht_move_speed_saved)
label(sht_move_speed_factor)

sht_move_speed_mem:
  cmp dword ptr [sht_move_speed_factor],0
  jle sht_move_speed_code
  mov rax,[sht_player_pawn]
  test rax,rax
  je sht_move_speed_code
  cmp [rbx+0x20],rax
  jne sht_move_speed_code
  mulss xmm0,dword ptr [sht_move_speed_factor]

sht_move_speed_code:
  readmem(sht_move_speed_site,5)
  jmp sht_move_speed_return

sht_move_speed_saved:
  readmem(sht_move_speed_site,5)

align 0x10
sht_move_speed_factor:
  dd 0

sht_move_speed_site:
  jmp sht_move_speed_mem
sht_move_speed_return:

registersymbol(sht_move_speed_site)
registersymbol(sht_move_speed_saved)
registersymbol(sht_move_speed_factor)

[DISABLE]
sht_move_speed_site:
  readmem(sht_move_speed_saved,5)

unregistersymbol(sht_move_speed_factor)
unregistersymbol(sht_move_speed_saved)
unregistersymbol(sht_move_speed_site)
dealloc(sht_move_speed_mem)
