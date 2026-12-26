[ENABLE]
aobscanmodule(w3_infinite_equipment_durability_site,witcher3.exe,C5 FA 11 41 64 ?? 8B ?? 24 ?? ?? 8B ?? 24 ?? 48 83 C4)
assert(w3_infinite_equipment_durability_site,C5 FA 11 41 64)
alloc(w3_infinite_equipment_durability_mem,0x1000,w3_infinite_equipment_durability_site)
label(w3_infinite_equipment_durability_return)
label(w3_infinite_equipment_durability_code)

w3_infinite_equipment_durability_mem:
  comiss xmm0,[rcx+0x64]
  jae w3_infinite_equipment_durability_code
  movss xmm0,[rcx+0x64]

w3_infinite_equipment_durability_code:
  movss [rcx+0x64],xmm0
  jmp w3_infinite_equipment_durability_return

w3_infinite_equipment_durability_site:
  jmp w3_infinite_equipment_durability_mem
w3_infinite_equipment_durability_return:
registersymbol(w3_infinite_equipment_durability_site)

[DISABLE]
w3_infinite_equipment_durability_site:
  db C5 FA 11 41 64
unregistersymbol(w3_infinite_equipment_durability_site)
dealloc(w3_infinite_equipment_durability_mem)
