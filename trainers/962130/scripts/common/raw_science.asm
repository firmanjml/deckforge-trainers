[ENABLE]
aobscanmodule(grd_raw_science_scan,Maine-Win64-Shipping.exe,48 85 C0 0F 84 ?? ?? 00 00 48 63 B0 ?? ?? 00 00 ?? 33 ?? ?? 8B ?? ?? ?? 00 00 ?? 89 ?? 24)
aobscanregion(grd_raw_science_site,grd_raw_science_scan+0x9,grd_raw_science_scan+0xF,48 63 B0 ?? ?? 00 00)
aobscanmodule(grd_raw_science_ref,Maine-Win64-Shipping.exe,00 00 03 75 ?? 01 91 ?? ?? 00 00 8B ?? ?? ?? 00 00)
assert(grd_raw_science_site,48 63 B0 ?? ?? 00 00)
alloc(grd_raw_science_mem,0x1000,grd_raw_science_site)
label(grd_raw_science_at_1a)
label(grd_raw_science_return)
label(grd_raw_science_saved)
label(grd_raw_science_value)

grd_raw_science_mem:
  mov esi,dword ptr [grd_raw_science_value]
  test esi,esi
  jle grd_raw_science_at_1a
  db 89 B0 // mov dword ptr [rax], esi <r1>
  readmem(grd_raw_science_ref+0x7,2)
  db 00 00
  mov dword ptr [grd_raw_science_value],0

grd_raw_science_at_1a:
  db 48 63 B0 // movsxd rsi, dword ptr [rax] <s1>
  readmem(grd_raw_science_scan+0xC,2)
  db 00 00
  jmp grd_raw_science_return

grd_raw_science_saved:
  readmem(grd_raw_science_site,7)

align 0x10
grd_raw_science_value:
  dd 0

grd_raw_science_site:
  jmp grd_raw_science_mem
  nop 0x2
grd_raw_science_return:

registersymbol(grd_raw_science_site)
registersymbol(grd_raw_science_saved)
registersymbol(grd_raw_science_value)

[DISABLE]
grd_raw_science_site:
  readmem(grd_raw_science_saved,7)

unregistersymbol(grd_raw_science_value)
unregistersymbol(grd_raw_science_saved)
unregistersymbol(grd_raw_science_site)
dealloc(grd_raw_science_mem)
