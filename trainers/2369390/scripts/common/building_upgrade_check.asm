[ENABLE]
aobscanmodule(fc6_building_upgrade_check_site,FC_m64d3d12.dll,3B 43 18 72 ?? 48 83 ?? 20 48 ?? ?? 75 ?? ?? 01)
assert(fc6_building_upgrade_check_site,3B 43 18)
alloc(fc6_building_upgrade_check_saved,0x1000,fc6_building_upgrade_check_site)

fc6_building_upgrade_check_saved:
  readmem(fc6_building_upgrade_check_site,3)

fc6_building_upgrade_check_site:
  db 48 39 DB

registersymbol(fc6_building_upgrade_check_site)
registersymbol(fc6_building_upgrade_check_saved)

[DISABLE]
fc6_building_upgrade_check_site:
  readmem(fc6_building_upgrade_check_saved,3)
unregistersymbol(fc6_building_upgrade_check_saved)
unregistersymbol(fc6_building_upgrade_check_site)
dealloc(fc6_building_upgrade_check_saved)
