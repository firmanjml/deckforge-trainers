[ENABLE]
aobscanmodule(bsi_player_site,BioShockInfinite.exe,F3 0F 10 96 5C 02 00 00 0F 2F ?? 76 ?? F3 0F 10)
assert(bsi_player_site,F3 0F 10 96 5C 02 00 00)
alloc(bsi_player_mem,0x1000,bsi_player_site)
label(bsi_player_at_22)
label(bsi_player_at_37)
label(bsi_player_at_4a)
label(bsi_player_return)
label(bsi_infinite_health)
label(bsi_infinite_shield)
label(bsi_super_speed)
label(bsi_player)

bsi_player_mem:
  cmp byte ptr [esi+0x12af],1
  jne bsi_player_at_4a
  mov dword ptr [bsi_player],esi
  cmp dword ptr [bsi_infinite_health],1
  jne bsi_player_at_22
  mov dword ptr [esi+0x25fc],0x4b18967f

bsi_player_at_22:
  cmp dword ptr [bsi_infinite_shield],1
  jne bsi_player_at_37
  fld dword ptr [esi+0x2608]
  fstp dword ptr [esi+0x2604]

bsi_player_at_37:
  cmp dword ptr [bsi_super_speed],1
  jne bsi_player_at_4a
  mov dword ptr [esi+0x25c],0x451c4000

bsi_player_at_4a:
  movss xmm2,dword ptr [esi+0x25c]
  jmp bsi_player_return

align 0x10
bsi_infinite_health:
  dd 0

bsi_infinite_shield:
  dd 0

bsi_super_speed:
  dd 0

bsi_player:
  dd 0

bsi_player_site:
  jmp bsi_player_mem
  nop 0x3
bsi_player_return:

registersymbol(bsi_player_site)
registersymbol(bsi_infinite_health)
registersymbol(bsi_infinite_shield)
registersymbol(bsi_super_speed)
registersymbol(bsi_player)

[DISABLE]
bsi_player_site:
  db F3 0F 10 96 5C 02 00 00

unregistersymbol(bsi_player)
unregistersymbol(bsi_super_speed)
unregistersymbol(bsi_infinite_shield)
unregistersymbol(bsi_infinite_health)
unregistersymbol(bsi_player_site)
dealloc(bsi_player_mem)
