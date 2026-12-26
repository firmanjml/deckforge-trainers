[ENABLE]
aobscanmodule(ds2_infinite_urine_site,DS2.exe,C4 E1 FA 2C 8D ?? ?? 00 00 89 ?? ?? ?? 00 00 ?? FF ?? ?? 83 ?? ?? ?? 83)
assert(ds2_infinite_urine_site,C4 E1 FA 2C 8D ?? ?? 00 00)
alloc(ds2_infinite_urine_mem,0x1000,ds2_infinite_urine_site)
label(ds2_infinite_urine_return)
label(ds2_infinite_urine_saved)

ds2_infinite_urine_mem:
  db C7 85 // mov dword ptr [rbp+gauge offset],999.0
  readmem(ds2_infinite_urine_site+0x5,4)
  db 00 C0 79 44
  readmem(ds2_infinite_urine_site,9)
  jmp ds2_infinite_urine_return

ds2_infinite_urine_saved:
  readmem(ds2_infinite_urine_site,9)

ds2_infinite_urine_site:
  jmp ds2_infinite_urine_mem
  nop 0x4
ds2_infinite_urine_return:

registersymbol(ds2_infinite_urine_site)
registersymbol(ds2_infinite_urine_saved)

[DISABLE]
ds2_infinite_urine_site:
  readmem(ds2_infinite_urine_saved,9)

unregistersymbol(ds2_infinite_urine_saved)
unregistersymbol(ds2_infinite_urine_site)
dealloc(ds2_infinite_urine_mem)
