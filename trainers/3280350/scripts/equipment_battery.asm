[ENABLE]
aobscanmodule(ds2_equipment_battery_scan,DS2.exe,E9 ?? ?? ?? ?? C5 E0 57 ?? ?? ?? ?? ?? C5 ?? 5C ?? C5 ?? 5F ?? C5 FA 11 89 ?? ?? ?? ?? E9)
aobscanregion(ds2_equipment_battery_site,ds2_equipment_battery_scan+0x15,ds2_equipment_battery_scan+0x1C,C5 FA 11 89 ?? ?? ?? ??)
assert(ds2_equipment_battery_site,C5 FA 11 89 ?? ?? ?? ??)
alloc(ds2_equipment_battery_mem,0x1000,ds2_equipment_battery_site)
label(ds2_equipment_battery_return)
label(ds2_equipment_battery_saved)

ds2_equipment_battery_mem:
  push rdx
  db 48 8D 91 // lea rdx,[rcx+battery offset]
  readmem(ds2_equipment_battery_site+0x4,4)
  movss xmm1,dword ptr [rdx+4]
  pop rdx
  readmem(ds2_equipment_battery_site,8)
  jmp ds2_equipment_battery_return

ds2_equipment_battery_saved:
  readmem(ds2_equipment_battery_site,8)

ds2_equipment_battery_site:
  jmp ds2_equipment_battery_mem
  nop 0x3
ds2_equipment_battery_return:

registersymbol(ds2_equipment_battery_site)
registersymbol(ds2_equipment_battery_saved)

[DISABLE]
ds2_equipment_battery_site:
  readmem(ds2_equipment_battery_saved,8)

unregistersymbol(ds2_equipment_battery_saved)
unregistersymbol(ds2_equipment_battery_site)
dealloc(ds2_equipment_battery_mem)
