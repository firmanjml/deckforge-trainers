[ENABLE]
aobscanmodule(grd_infinite_analyzer_charges_site,Maine-Win64-Shipping.exe,F3 0F 10 81 ?? ?? 00 00 F3 0F 58 ?? F3 0F 5C ?? ?? ?? ?? ?? F3 0F 2D ?? D1 F8 C3)
assert(grd_infinite_analyzer_charges_site,F3 0F 10 81 ?? ?? 00 00)
alloc(grd_infinite_analyzer_charges_mem,0x1000,grd_infinite_analyzer_charges_site)
label(grd_infinite_analyzer_charges_return)
label(grd_infinite_analyzer_charges_saved)

grd_infinite_analyzer_charges_mem:
  db 48 8D 81 // lea rax, [rcx] <s1>
  readmem(grd_infinite_analyzer_charges_site+0x4,2)
  db 00 00
  cvtsi2ss xmm0,dword ptr [rax+8]
  movss dword ptr [rax],xmm0
  jmp grd_infinite_analyzer_charges_return

grd_infinite_analyzer_charges_saved:
  readmem(grd_infinite_analyzer_charges_site,8)

grd_infinite_analyzer_charges_site:
  jmp grd_infinite_analyzer_charges_mem
  nop 0x3
grd_infinite_analyzer_charges_return:

registersymbol(grd_infinite_analyzer_charges_site)
registersymbol(grd_infinite_analyzer_charges_saved)

[DISABLE]
grd_infinite_analyzer_charges_site:
  readmem(grd_infinite_analyzer_charges_saved,8)

unregistersymbol(grd_infinite_analyzer_charges_saved)
unregistersymbol(grd_infinite_analyzer_charges_site)
dealloc(grd_infinite_analyzer_charges_mem)
