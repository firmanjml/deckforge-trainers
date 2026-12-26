[ENABLE]
aobscanmodule(ah_infinite_cartridge_energy_site,AtomicHeart-Win64-Shipping.exe,F3 0F 10 40 48 F3 ?? 0F 5E ?? 4C 48 83 C4)
assert(ah_infinite_cartridge_energy_site,F3 0F 10 40 48)
alloc(ah_infinite_cartridge_energy_mem,0x1000,ah_infinite_cartridge_energy_site)
label(ah_infinite_cartridge_energy_return)
label(ah_infinite_cartridge_energy_code)

ah_infinite_cartridge_energy_mem:

ah_infinite_cartridge_energy_code:
  movss xmm0,[rax+0x4C]
  movss [rax+0x48],xmm0
  jmp ah_infinite_cartridge_energy_return

ah_infinite_cartridge_energy_site:
  jmp ah_infinite_cartridge_energy_mem
ah_infinite_cartridge_energy_return:
registersymbol(ah_infinite_cartridge_energy_site)

[DISABLE]
ah_infinite_cartridge_energy_site:
  db F3 0F 10 40 48
unregistersymbol(ah_infinite_cartridge_energy_site)
dealloc(ah_infinite_cartridge_energy_mem)
