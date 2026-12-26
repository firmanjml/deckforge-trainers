[ENABLE]
aobscanmodule(ah_instant_dodge_cooldown_scan,AtomicHeart-Win64-Shipping.exe,48 8B ?? ?? ?? 00 00 F3 0F 10 80 44 03 00 00 C3)
aobscanregion(ah_instant_dodge_cooldown_site,ah_instant_dodge_cooldown_scan+0x7,ah_instant_dodge_cooldown_scan+0xE,F3 0F 10 80 44 03 00 00)
assert(ah_instant_dodge_cooldown_site,F3 0F 10 80 44 03 00 00)
alloc(ah_instant_dodge_cooldown_mem,0x1000,ah_instant_dodge_cooldown_site)
label(ah_instant_dodge_cooldown_return)
label(ah_instant_dodge_cooldown_code)

ah_instant_dodge_cooldown_mem:
  movss xmm0,[rax+0x350]
  movss [rax+0x340],xmm0
  movss xmm0,[rax+0x354]
  movss [rax+0x344],xmm0

ah_instant_dodge_cooldown_code:
  jmp ah_instant_dodge_cooldown_return

ah_instant_dodge_cooldown_site:
  jmp ah_instant_dodge_cooldown_mem
  nop 0x3
ah_instant_dodge_cooldown_return:
registersymbol(ah_instant_dodge_cooldown_site)

[DISABLE]
ah_instant_dodge_cooldown_site:
  db F3 0F 10 80 44 03 00 00
unregistersymbol(ah_instant_dodge_cooldown_site)
dealloc(ah_instant_dodge_cooldown_mem)
