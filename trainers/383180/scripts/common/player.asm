[ENABLE]
aobscanmodule(dir_player_site,gamedll_x64_rwdi.dll,0F 2F 80 BC 0D 00 00 0F 82 ?? ?? ?? ?? 33 ?? 48 ?? 05)
assert(dir_player_site,0F 2F 80 BC 0D 00 00)
alloc(dir_player_mem,0x1000,dir_player_site)
label(dir_player_at_1a)
label(dir_player_at_2d)
label(dir_player_return)
label(dir_infinite_health)
label(dir_infinite_stamina)
label(dir_player)

dir_player_mem:
  mov qword ptr [dir_player],rax
  cmp dword ptr [dir_infinite_health],1
  jne dir_player_at_1a
  mov dword ptr [rax+0xd2c],0x4b18967f

dir_player_at_1a:
  cmp dword ptr [dir_infinite_stamina],1
  jne dir_player_at_2d
  mov dword ptr [rax+0xdbc],0x42c60000

dir_player_at_2d:
  comiss xmm0,dword ptr [rax+0xdbc]
  jmp dir_player_return

align 0x10
dir_infinite_health:
  dd 0

dir_infinite_stamina:
  dd 0

dir_player:
  dq 0

dir_player_site:
  jmp dir_player_mem
  nop 0x2
dir_player_return:

registersymbol(dir_player_site)
registersymbol(dir_infinite_health)
registersymbol(dir_infinite_stamina)
registersymbol(dir_player)

[DISABLE]
dir_player_site:
  db 0F 2F 80 BC 0D 00 00

unregistersymbol(dir_player)
unregistersymbol(dir_infinite_stamina)
unregistersymbol(dir_infinite_health)
unregistersymbol(dir_player_site)
dealloc(dir_player_mem)
