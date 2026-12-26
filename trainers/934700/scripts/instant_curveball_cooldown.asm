[ENABLE]
aobscanmodule(di2_instant_curveball_cooldown_site,DeadIsland-Win64-Shipping.exe,0F 28 CA F3 0F 58 C8 0F 57 ?? 0F 2F ?? F3 0F 11 ?? ?? ?? 00 00)
assert(di2_instant_curveball_cooldown_site,0F 28 CA F3 0F 58 C8)
alloc(di2_instant_curveball_cooldown_mem,0x1000,di2_instant_curveball_cooldown_site)
label(di2_instant_curveball_cooldown_return)
label(di2_instant_curveball_cooldown_code)

di2_instant_curveball_cooldown_mem:

di2_instant_curveball_cooldown_code:
  xorps xmm2,xmm2
  movaps xmm1,xmm2
  addss xmm1,xmm0
  jmp di2_instant_curveball_cooldown_return

di2_instant_curveball_cooldown_site:
  jmp di2_instant_curveball_cooldown_mem
  nop 0x2
di2_instant_curveball_cooldown_return:
registersymbol(di2_instant_curveball_cooldown_site)

[DISABLE]
di2_instant_curveball_cooldown_site:
  db 0F 28 CA F3 0F 58 C8
unregistersymbol(di2_instant_curveball_cooldown_site)
dealloc(di2_instant_curveball_cooldown_mem)
