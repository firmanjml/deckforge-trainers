[ENABLE]
aobscanmodule(di_player_site,gamedll_x64_rwdi.dll,0F 2F 80 BC 0D 00 00 0F 82 ?? ?? ?? ?? 33 ?? 48 ?? 05)
assert(di_player_site,0F 2F 80 BC 0D 00 00)
alloc(di_player_mem,0x1000,di_player_site)
label(di_player_at_1a)
label(di_player_at_2d)
label(di_player_return)
label(di_infinite_health)
label(di_infinite_stamina)
label(di_player)

di_player_mem:
  mov qword ptr [di_player],rax
  cmp dword ptr [di_infinite_health],1
  jne di_player_at_1a
  mov dword ptr [rax+0xd2c],0x4b18967f

di_player_at_1a:
  cmp dword ptr [di_infinite_stamina],1
  jne di_player_at_2d
  mov dword ptr [rax+0xdbc],0x42c60000

di_player_at_2d:
  comiss xmm0,dword ptr [rax+0xdbc]
  jmp di_player_return

align 0x10
di_infinite_health:
  dd 0

di_infinite_stamina:
  dd 0

di_player:
  dq 0

di_player_site:
  jmp di_player_mem
  nop 0x2
di_player_return:

registersymbol(di_player_site)
registersymbol(di_infinite_health)
registersymbol(di_infinite_stamina)
registersymbol(di_player)

[DISABLE]
di_player_site:
  db 0F 2F 80 BC 0D 00 00

unregistersymbol(di_player)
unregistersymbol(di_infinite_stamina)
unregistersymbol(di_infinite_health)
unregistersymbol(di_player_site)
dealloc(di_player_mem)
