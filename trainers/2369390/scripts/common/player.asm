[ENABLE]
aobscanmodule(fc6_player_site,FC_m64d3d12.dll,48 8B 4F 48 F3 0F 5D C6 ?? 33 ?? ?? 33 ?? 48)
assert(fc6_player_site,48 8B 4F 48 F3 0F 5D C6)
alloc(fc6_player_mem,0x1000,fc6_player_site)
label(fc6_player_at_31)
label(fc6_player_return)
label(fc6_infinite_health)
label(fc6_health_object)
label(fc6_player)

fc6_player_mem:
  mov rcx,qword ptr [rdi+0x48]
  mov qword ptr [fc6_player],rdi
  mov qword ptr [fc6_health_object],rcx
  test rcx,rcx
  je fc6_player_at_31
  cmp dword ptr [fc6_infinite_health],1
  jne fc6_player_at_31
  movss dword ptr [rcx+0x18],xmm6
  movss xmm0,xmm6

fc6_player_at_31:
  minss xmm0,xmm6
  jmp fc6_player_return

align 0x10
fc6_infinite_health:
  dd 0

fc6_health_object:
  dq 0

fc6_player:
  dq 0

fc6_player_site:
  jmp fc6_player_mem
  nop 0x3
fc6_player_return:

registersymbol(fc6_player_site)
registersymbol(fc6_infinite_health)
registersymbol(fc6_health_object)
registersymbol(fc6_player)

[DISABLE]
fc6_player_site:
  db 48 8B 4F 48 F3 0F 5D C6

unregistersymbol(fc6_player)
unregistersymbol(fc6_health_object)
unregistersymbol(fc6_infinite_health)
unregistersymbol(fc6_player_site)
dealloc(fc6_player_mem)
