[ENABLE]
aobscanmodule(bs1_no_reload_site,BioshockHD.exe,F3 0F 2A 86 F4 04 00 00 8B)
assert(bs1_no_reload_site,F3 0F 2A 86 F4 04 00 00)
alloc(bs1_no_reload_mem,0x1000,bs1_no_reload_site)
label(bs1_no_reload_return)

bs1_no_reload_mem:
  mov dword ptr [esi+0x4f4],9
  cvtsi2ss xmm0,dword ptr [esi+0x4f4]
  jmp bs1_no_reload_return

bs1_no_reload_site:
  jmp bs1_no_reload_mem
  nop 0x3
bs1_no_reload_return:

registersymbol(bs1_no_reload_site)

[DISABLE]
bs1_no_reload_site:
  db F3 0F 2A 86 F4 04 00 00

unregistersymbol(bs1_no_reload_site)
dealloc(bs1_no_reload_mem)
