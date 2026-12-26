[ENABLE]
aobscanmodule(fc6_player_speed_runtime_site,FC_m64d3d12.dll,0F 28 C8 0F 28 D0 F3 0F 59 ?? F3 0F 11 ?? F3 0F 59 ?? 04 F3 0F 11 ?? 04 F3 0F 59 ?? 08 F3 0F 11 ?? 08 48 8B ?? 10 E8)
assert(fc6_player_speed_runtime_site,0F 28 C8 0F 28 D0)
alloc(fc6_player_speed_runtime_mem,0x1000,fc6_player_speed_runtime_site)
label(fc6_player_speed_runtime_at_15)
label(fc6_player_speed_runtime_return)
label(fc6_player_speed)

fc6_player_speed_runtime_mem:
  cmp dword ptr [fc6_player_speed],0
  je fc6_player_speed_runtime_at_15
  mulss xmm0,dword ptr [fc6_player_speed]

fc6_player_speed_runtime_at_15:
  movaps xmm1,xmm0
  movaps xmm2,xmm0
  jmp fc6_player_speed_runtime_return

align 0x10
fc6_player_speed:
  dd 0

fc6_player_speed_runtime_site:
  jmp fc6_player_speed_runtime_mem
  nop 0x1
fc6_player_speed_runtime_return:

registersymbol(fc6_player_speed_runtime_site)
registersymbol(fc6_player_speed)

[DISABLE]
fc6_player_speed_runtime_site:
  db 0F 28 C8 0F 28 D0

unregistersymbol(fc6_player_speed)
unregistersymbol(fc6_player_speed_runtime_site)
dealloc(fc6_player_speed_runtime_mem)
