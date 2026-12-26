[ENABLE]
aobscanmodule(ah_no_crafting_requirements_site,AtomicHeart-Win64-Shipping.exe,C1 E8 1D A8 01 0F 85 ?? ?? 00 00 83 7E 30 00 0F 8E ?? ?? 00 00)
assert(ah_no_crafting_requirements_site,C1 E8 1D A8 01)
alloc(ah_no_crafting_requirements_mem,0x1000,ah_no_crafting_requirements_site)
label(ah_no_crafting_requirements_return)
label(ah_no_crafting_requirements_code)

ah_no_crafting_requirements_mem:
  shr eax,0x1D
  test al,0x1
  jne ah_no_crafting_requirements_code
  mov dword ptr [rsi+0x30],0x0

ah_no_crafting_requirements_code:
  jmp ah_no_crafting_requirements_return

ah_no_crafting_requirements_site:
  jmp ah_no_crafting_requirements_mem
ah_no_crafting_requirements_return:
registersymbol(ah_no_crafting_requirements_site)

[DISABLE]
ah_no_crafting_requirements_site:
  db C1 E8 1D A8 01
unregistersymbol(ah_no_crafting_requirements_site)
dealloc(ah_no_crafting_requirements_mem)
