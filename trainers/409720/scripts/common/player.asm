[ENABLE]
aobscanmodule(bs2_player_site,Bioshock2HD.exe,F6 83 4C 0B 00 00 01 0F 84 ?? ?? 00 00 33 ?? 39)
assert(bs2_player_site,F6 83 4C 0B 00 00 01)
alloc(bs2_player_mem,0x1000,bs2_player_site)
label(bs2_player_at_19)
label(bs2_player_at_62)
label(bs2_player_at_73)
label(bs2_player_return)
label(bs2_infinite_health)
label(bs2_super_jump)
label(bs2_saved_xmm0)
label(bs2_saved_xmm1)
label(bs2_player)

bs2_player_mem:
  mov dword ptr [bs2_player],ebx
  cmp dword ptr [bs2_infinite_health],1
  jne bs2_player_at_19
  mov dword ptr [ebx+0x5dc],0x47c34f80

bs2_player_at_19:
  movups [bs2_saved_xmm0],xmm0
  movups [bs2_saved_xmm1],xmm1
  push 0x447a0000
  movss xmm0,dword ptr [esp]
  movss xmm1,dword ptr [ebx+0x550]
  add esp,4
  cmp dword ptr [bs2_super_jump],1
  jne bs2_player_at_62
  comiss xmm0,xmm1
  jb bs2_player_at_73
  addss xmm1,xmm0
  movss dword ptr [ebx+0x550],xmm1
  mov dword ptr [ebx+0x59c],0x4e6e6b28
  jmp bs2_player_at_73

bs2_player_at_62:
  comiss xmm0,xmm1
  jae bs2_player_at_73
  subss xmm1,xmm0
  movss dword ptr [ebx+0x550],xmm1

bs2_player_at_73:
  movups xmm0,[bs2_saved_xmm0]
  movups xmm1,[bs2_saved_xmm1]
  test byte ptr [ebx+0xb4c],1
  jmp bs2_player_return

align 0x10
bs2_infinite_health:
  dd 0

bs2_super_jump:
  dd 0

bs2_saved_xmm0:
  dq 0
  dq 0

bs2_saved_xmm1:
  dq 0
  dq 0

bs2_player:
  dd 0

bs2_player_site:
  jmp bs2_player_mem
  nop 0x2
bs2_player_return:

registersymbol(bs2_player_site)
registersymbol(bs2_infinite_health)
registersymbol(bs2_super_jump)
registersymbol(bs2_saved_xmm0)
registersymbol(bs2_saved_xmm1)
registersymbol(bs2_player)

[DISABLE]
bs2_player_site:
  db F6 83 4C 0B 00 00 01

unregistersymbol(bs2_player)
unregistersymbol(bs2_saved_xmm1)
unregistersymbol(bs2_saved_xmm0)
unregistersymbol(bs2_super_jump)
unregistersymbol(bs2_infinite_health)
unregistersymbol(bs2_player_site)
dealloc(bs2_player_mem)
