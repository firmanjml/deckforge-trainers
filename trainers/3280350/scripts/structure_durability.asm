[ENABLE]
aobscanmodule(ds2_road_durability_scan,DS2.exe,C4 C1 ?? 5E ?? C5 ?? 59 ?? C4 C1 6A 59 DB C5 FA 5C CB)
aobscanregion(ds2_road_durability_site,ds2_road_durability_scan+0x9,ds2_road_durability_scan+0x11,C4 C1 6A 59 DB C5 FA 5C CB)
assert(ds2_road_durability_site,C4 C1 6A 59 DB C5 FA 5C CB)
alloc(ds2_road_durability_mem,0x1000,ds2_road_durability_site)
label(ds2_road_durability_return)
label(ds2_road_durability_saved)
label(ds2_road_full)
aobscanmodule(ds2_building_durability_site,DS2.exe,C5 F8 2F CE 77 04 C5 ?? 5D ?? C5 FA 11 ?? ?? ?? 00 00)
assert(ds2_building_durability_site,C5 F8 2F CE 77 04)
alloc(ds2_building_durability_mem,0x1000,ds2_building_durability_site)
label(ds2_building_durability_return)
label(ds2_building_durability_saved)
label(ds2_building_full)

ds2_road_durability_mem:
  movss xmm1,dword ptr [ds2_road_full]
  jmp ds2_road_durability_return

ds2_road_durability_saved:
  readmem(ds2_road_durability_site,9)

align 0x10
ds2_road_full:
  dd 0x42C80000


ds2_building_durability_mem:
  movss xmm1,dword ptr [ds2_building_full]
  movaps xmm6,xmm1
  jmp ds2_building_durability_return

ds2_building_durability_saved:
  readmem(ds2_building_durability_site,6)

align 0x10
ds2_building_full:
  dd 0x4E6E6B28

ds2_road_durability_site:
  jmp ds2_road_durability_mem
  nop 0x4
ds2_road_durability_return:

ds2_building_durability_site:
  jmp ds2_building_durability_mem
  nop 0x1
ds2_building_durability_return:

registersymbol(ds2_road_durability_site)
registersymbol(ds2_road_durability_saved)
registersymbol(ds2_building_durability_site)
registersymbol(ds2_building_durability_saved)

[DISABLE]
ds2_road_durability_site:
  readmem(ds2_road_durability_saved,9)

ds2_building_durability_site:
  readmem(ds2_building_durability_saved,6)

unregistersymbol(ds2_road_durability_saved)
unregistersymbol(ds2_road_durability_site)
unregistersymbol(ds2_building_durability_saved)
unregistersymbol(ds2_building_durability_site)
dealloc(ds2_road_durability_mem)
dealloc(ds2_building_durability_mem)
