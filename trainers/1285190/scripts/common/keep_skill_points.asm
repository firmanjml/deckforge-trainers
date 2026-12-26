[ENABLE]
aobscanmodule(bl4_keep_skill_points_scan,Borderlands4.exe,78 ?? 39 ?? ?? ?? 00 00 7E ?? ?? 8B ?? ?? ?? 00 00 ?? ?? ?? ?? ?? 39 ?? 74)
aobscanregion(bl4_keep_skill_points_site,bl4_keep_skill_points_scan+0x16,bl4_keep_skill_points_scan+0x17,39 ??)
assert(bl4_keep_skill_points_site,39 ??)
alloc(bl4_keep_skill_points_saved,0x1000,bl4_keep_skill_points_site)

bl4_keep_skill_points_saved:
  readmem(bl4_keep_skill_points_site,2)

bl4_keep_skill_points_site:
  db 39 C0

registersymbol(bl4_keep_skill_points_site)
registersymbol(bl4_keep_skill_points_saved)

[DISABLE]
bl4_keep_skill_points_site:
  readmem(bl4_keep_skill_points_saved,2)
unregistersymbol(bl4_keep_skill_points_saved)
unregistersymbol(bl4_keep_skill_points_site)
dealloc(bl4_keep_skill_points_saved)
