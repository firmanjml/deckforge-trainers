[ENABLE]
aobscanmodule(ah_recipe_list_check_site,AtomicHeart-Win64-Shipping.exe,74 ?? 48 83 ?? 08 ?? ?? ?? 75 ?? ?? 8B ?? ?? 03 00 00 ?? 63 ?? ?? ?? 00 00 ?? 8D ?? ?? ?? ?? ?? 74 ?? ?? ?? ?? 74 ?? ?? 83 ?? 08 ?? ?? ?? 75 ?? ?? 63 ?? ?? 8D)
assert(ah_recipe_list_check_site,74)
alloc(ah_recipe_list_check_saved,0x1000,ah_recipe_list_check_site)

ah_recipe_list_check_saved:
  readmem(ah_recipe_list_check_site,1)

ah_recipe_list_check_site:
  db EB

registersymbol(ah_recipe_list_check_site)
registersymbol(ah_recipe_list_check_saved)

[DISABLE]
ah_recipe_list_check_site:
  readmem(ah_recipe_list_check_saved,1)
unregistersymbol(ah_recipe_list_check_saved)
unregistersymbol(ah_recipe_list_check_site)
dealloc(ah_recipe_list_check_saved)
