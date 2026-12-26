[ENABLE]
aobscanmodule(dl1_infinite_weapon_durability_scan,gamedll_x64_rwdi.dll,0F 2F C7 76 ?? ?? ?? ?? ?? ?? ?? F3 0F 10 77 04 FF 90 ?? ?? 00 00 F3 0F 5E F0)
aobscanregion(dl1_infinite_weapon_durability_site,dl1_infinite_weapon_durability_scan+0xB,dl1_infinite_weapon_durability_scan+0xF,F3 0F 10 77 04)
assert(dl1_infinite_weapon_durability_site,F3 0F 10 77 04)
alloc(dl1_infinite_weapon_durability_mem,0x1000,dl1_infinite_weapon_durability_site)
label(dl1_infinite_weapon_durability_return)

dl1_infinite_weapon_durability_mem:
  movss xmm6,xmm0
  movss [rdi+0x4],xmm0
  jmp dl1_infinite_weapon_durability_return

dl1_infinite_weapon_durability_site:
  jmp dl1_infinite_weapon_durability_mem
dl1_infinite_weapon_durability_return:

registersymbol(dl1_infinite_weapon_durability_site)

[DISABLE]
dl1_infinite_weapon_durability_site:
  db F3 0F 10 77 04

unregistersymbol(dl1_infinite_weapon_durability_site)
dealloc(dl1_infinite_weapon_durability_mem)
