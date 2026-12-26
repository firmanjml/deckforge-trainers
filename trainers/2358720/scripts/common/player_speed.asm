[ENABLE]
aobscanmodule(bmw_player_speed_site,b1-Win64-Shipping.exe,F3 0F 10 8B ?? ?? 00 00 EB ?? F3 0F 10 ?? ?? ?? ?? ?? 48 8B ?? ?? ?? 8B ?? F3 0F 59 ?? ?? ?? ?? 48 8B ?? FF 90)
assert(bmw_player_speed_site,F3 0F 10 8B ?? ?? 00 00)
alloc(bmw_player_speed_mem,0x1000,bmw_player_speed_site)
label(bmw_player_speed_scale)
label(bmw_player_speed_end)
label(bmw_player_speed_return)
label(bmw_player_speed_saved)
label(bmw_player_speed_factor)

bmw_player_speed_mem:
  readmem(bmw_player_speed_site,8)
  push rax
  cmp dword ptr [bmw_player_speed_factor],0
  jle bmw_player_speed_end
  mov rax,[bmw_player]
  cmp rax,rbx
  je bmw_player_speed_scale
  cmp [rbx+0x20],rax
  jne bmw_player_speed_end

bmw_player_speed_scale:
  mulss xmm1,dword ptr [bmw_player_speed_factor]

bmw_player_speed_end:
  pop rax
  jmp bmw_player_speed_return

bmw_player_speed_saved:
  readmem(bmw_player_speed_site,8)

align 0x10
bmw_player_speed_factor:
  dd 0

bmw_player_speed_site:
  jmp bmw_player_speed_mem
  nop 0x3
bmw_player_speed_return:

registersymbol(bmw_player_speed_site)
registersymbol(bmw_player_speed_saved)
registersymbol(bmw_player_speed_factor)

[DISABLE]
bmw_player_speed_site:
  readmem(bmw_player_speed_saved,8)

unregistersymbol(bmw_player_speed_factor)
unregistersymbol(bmw_player_speed_saved)
unregistersymbol(bmw_player_speed_site)
dealloc(bmw_player_speed_mem)
