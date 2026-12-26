[ENABLE]
aobscanmodule(fc6_fishing_line_wont_break_site,FC_m64d3d12.dll,F3 0F 10 B7 ?? ?? 00 00 E8 ?? ?? ?? ?? 0F 10 ?? ?? ?? 00 00)
assert(fc6_fishing_line_wont_break_site,F3 0F 10 B7 ?? ?? 00 00)
alloc(fc6_fishing_line_wont_break_mem,0x1000,fc6_fishing_line_wont_break_site)
label(fc6_fishing_line_wont_break_return)
label(fc6_fishing_line_wont_break_saved)

fc6_fishing_line_wont_break_mem:
  db C7 87 // mov dword ptr [rdi], 0x3f800000 <s1>
  readmem(fc6_fishing_line_wont_break_site+0x4,2)
  db 00 00 00 00 80 3F
  db F3 0F 10 B7 // movss xmm6, dword ptr [rdi] <s1>
  readmem(fc6_fishing_line_wont_break_site+0x4,2)
  db 00 00
  jmp fc6_fishing_line_wont_break_return

fc6_fishing_line_wont_break_saved:
  readmem(fc6_fishing_line_wont_break_site,8)

fc6_fishing_line_wont_break_site:
  jmp fc6_fishing_line_wont_break_mem
  nop 0x3
fc6_fishing_line_wont_break_return:

registersymbol(fc6_fishing_line_wont_break_site)
registersymbol(fc6_fishing_line_wont_break_saved)

[DISABLE]
fc6_fishing_line_wont_break_site:
  readmem(fc6_fishing_line_wont_break_saved,8)

unregistersymbol(fc6_fishing_line_wont_break_saved)
unregistersymbol(fc6_fishing_line_wont_break_site)
dealloc(fc6_fishing_line_wont_break_mem)
