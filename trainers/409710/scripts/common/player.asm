[ENABLE]
aobscanmodule(bs1_player_site,BioshockHD.exe,F6 86 14 06 00 00 01 74 ?? 83 BE ?? ?? 00 00 00 74)
assert(bs1_player_site,F6 86 14 06 00 00 01)
alloc(bs1_player_mem,0x1000,bs1_player_site)
label(bs1_player_at_20)
label(bs1_player_at_69)
label(bs1_player_at_7a)
label(bs1_player_at_88)
label(bs1_player_return)
label(bs1_infinite_health)
label(bs1_super_jump)
label(bs1_saved_xmm0)
label(bs1_saved_xmm1)

bs1_player_mem:
  cmp byte ptr [esi+0x614],1
  jne bs1_player_at_88
  cmp dword ptr [bs1_infinite_health],1
  jne bs1_player_at_20
  mov dword ptr [esi+0x57c],0x47c34f80

bs1_player_at_20:
  movups [bs1_saved_xmm0],xmm0
  movups [bs1_saved_xmm1],xmm1
  push 0x447a0000
  movss xmm0,dword ptr [esp]
  movss xmm1,dword ptr [esi+0x518]
  add esp,4
  cmp dword ptr [bs1_super_jump],1
  jne bs1_player_at_69
  comiss xmm0,xmm1
  jb bs1_player_at_7a
  addss xmm1,xmm0
  movss dword ptr [esi+0x518],xmm1
  mov dword ptr [esi+0x540],0x4e6e6b28
  jmp bs1_player_at_7a

bs1_player_at_69:
  comiss xmm0,xmm1
  jae bs1_player_at_7a
  subss xmm1,xmm0
  movss dword ptr [esi+0x518],xmm1

bs1_player_at_7a:
  movups xmm0,[bs1_saved_xmm0]
  movups xmm1,[bs1_saved_xmm1]

bs1_player_at_88:
  test byte ptr [esi+0x614],1
  jmp bs1_player_return

align 0x10
bs1_infinite_health:
  dd 0

bs1_super_jump:
  dd 0

bs1_saved_xmm0:
  dq 0
  dq 0

bs1_saved_xmm1:
  dq 0
  dq 0

bs1_player_site:
  jmp bs1_player_mem
  nop 0x2
bs1_player_return:

registersymbol(bs1_player_site)
registersymbol(bs1_infinite_health)
registersymbol(bs1_super_jump)
registersymbol(bs1_saved_xmm0)
registersymbol(bs1_saved_xmm1)

[DISABLE]
bs1_player_site:
  db F6 86 14 06 00 00 01

unregistersymbol(bs1_saved_xmm1)
unregistersymbol(bs1_saved_xmm0)
unregistersymbol(bs1_super_jump)
unregistersymbol(bs1_infinite_health)
unregistersymbol(bs1_player_site)
dealloc(bs1_player_mem)
