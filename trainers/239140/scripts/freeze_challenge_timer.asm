[ENABLE]
aobscanmodule(dl1_challenge_timer_site,gamedll_x64_rwdi.dll,F3 0F 58 83 F0 00 00 00 ?? ?? ?? ?? F3 0F 11 83 F0 00 00 00 48 85)
assert(dl1_challenge_timer_site,F3 0F 58 83 F0 00 00 00)
alloc(dl1_challenge_timer_mem,0x1000,dl1_challenge_timer_site)
aobscanmodule(dl1_challenge_timer_display_site,gamedll_x64_rwdi.dll,F3 0F 58 40 D8 F3 0F 11 40 D8)
assert(dl1_challenge_timer_display_site,F3 0F 58 40 D8)
alloc(dl1_challenge_timer_display_mem,0x1000,dl1_challenge_timer_display_site)
label(dl1_challenge_timer_return)
label(dl1_challenge_timer_display_return)

dl1_challenge_timer_mem:
  xorps xmm0,xmm0
  addss xmm0,[rbx+0xF0]
  jmp dl1_challenge_timer_return

dl1_challenge_timer_display_mem:
  xorps xmm0,xmm0
  addss xmm0,[rax-0x28]
  jmp dl1_challenge_timer_display_return

dl1_challenge_timer_site:
  jmp dl1_challenge_timer_mem
  nop 0x3
dl1_challenge_timer_return:

dl1_challenge_timer_display_site:
  jmp dl1_challenge_timer_display_mem
dl1_challenge_timer_display_return:

registersymbol(dl1_challenge_timer_site)
registersymbol(dl1_challenge_timer_display_site)

[DISABLE]
dl1_challenge_timer_site:
  db F3 0F 58 83 F0 00 00 00

dl1_challenge_timer_display_site:
  db F3 0F 58 40 D8

unregistersymbol(dl1_challenge_timer_display_site)
unregistersymbol(dl1_challenge_timer_site)
dealloc(dl1_challenge_timer_mem)
dealloc(dl1_challenge_timer_display_mem)
