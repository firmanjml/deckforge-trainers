[ENABLE]
aobscanmodule(ah_ability_check_hook_site,AtomicHeart-Win64-Shipping.exe,48 8D 8B ?? ?? 00 00 ?? ?? ?? E8 ?? ?? ?? ?? ?? 8D ?? ?? ?? 00 00 0F 28 ?? E8 ?? ?? ?? ?? ?? 8D ?? ?? ?? 00 00 ?? ?? ?? E8 ?? ?? ?? ?? F3 0F 5F)
assert(ah_ability_check_hook_site,48 8D 8B ?? ?? 00 00)
alloc(ah_ability_check_hook_mem,0x1000,ah_ability_check_hook_site)
label(ah_ability_check_hook_return)
label(ah_ability_check_hook_saved)
label(ah_ability_check_hook_code)
label(ah_isability)

ah_ability_check_hook_mem:
  mov dword ptr [ah_isability],0x1

ah_ability_check_hook_code:
  db 48 8D 8B // lea rcx,[rbx+s1]
  readmem(ah_ability_check_hook_site+0x3,4)
  jmp ah_ability_check_hook_return

align 0x10
ah_isability:
  dd 0

ah_ability_check_hook_saved:
  readmem(ah_ability_check_hook_site,7)

ah_ability_check_hook_site:
  jmp ah_ability_check_hook_mem
  nop 0x2
ah_ability_check_hook_return:
registersymbol(ah_ability_check_hook_site)
registersymbol(ah_ability_check_hook_saved)
registersymbol(ah_isability)

[DISABLE]
ah_ability_check_hook_site:
  readmem(ah_ability_check_hook_saved,7)
unregistersymbol(ah_isability)
unregistersymbol(ah_ability_check_hook_saved)
unregistersymbol(ah_ability_check_hook_site)
dealloc(ah_ability_check_hook_mem)
