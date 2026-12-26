[ENABLE]
aobscanmodule(ds2_equipment_durability_site,DS2.exe,C5 FA 10 B5 ?? ?? 00 00 0F B6 ?? C5 ?? 6E)
assert(ds2_equipment_durability_site,C5 FA 10 B5 ?? ?? 00 00)
alloc(ds2_equipment_durability_mem,0x1000,ds2_equipment_durability_site)
label(ds2_equipment_durability_return)
label(ds2_equipment_durability_saved)

ds2_equipment_durability_mem:
  xorps xmm6,xmm6
  db F3 0F 11 B5 // movss dword ptr [rbp+wear offset],xmm6
  readmem(ds2_equipment_durability_site+0x4,4)
  jmp ds2_equipment_durability_return

ds2_equipment_durability_saved:
  readmem(ds2_equipment_durability_site,8)

ds2_equipment_durability_site:
  jmp ds2_equipment_durability_mem
  nop 0x3
ds2_equipment_durability_return:

registersymbol(ds2_equipment_durability_site)
registersymbol(ds2_equipment_durability_saved)

[DISABLE]
ds2_equipment_durability_site:
  readmem(ds2_equipment_durability_saved,8)

unregistersymbol(ds2_equipment_durability_saved)
unregistersymbol(ds2_equipment_durability_site)
dealloc(ds2_equipment_durability_mem)
