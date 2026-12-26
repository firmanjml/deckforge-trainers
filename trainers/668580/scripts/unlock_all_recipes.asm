[ENABLE]
aobscanmodule(ah_unlock_all_recipes_site,AtomicHeart-Win64-Shipping.exe,4C 8B 81 ?? ?? 00 00 48 63 ?? ?? ?? 00 00 ?? 8D ?? ?? ?? ?? ?? 74 ?? ?? ?? ?? 74)
assert(ah_unlock_all_recipes_site,4C 8B 81 ?? ?? 00 00)
alloc(ah_unlock_all_recipes_saved,0x1000,ah_unlock_all_recipes_site)

ah_unlock_all_recipes_saved:
  readmem(ah_unlock_all_recipes_site,7)

ah_unlock_all_recipes_site:
  db B8 01 00 00 00 C3 90

registersymbol(ah_unlock_all_recipes_site)
registersymbol(ah_unlock_all_recipes_saved)

[DISABLE]
ah_unlock_all_recipes_site:
  readmem(ah_unlock_all_recipes_saved,7)
unregistersymbol(ah_unlock_all_recipes_saved)
unregistersymbol(ah_unlock_all_recipes_site)
dealloc(ah_unlock_all_recipes_saved)
