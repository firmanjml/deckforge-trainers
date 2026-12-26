[ENABLE]
aobscanmodule(bs2_no_reload_site,Bioshock2HD.exe,F3 0F 2A 86 10 05 00 00 8B 83 ?? ?? 00 00 C7)
assert(bs2_no_reload_site,F3 0F 2A 86 10 05 00 00)
alloc(bs2_no_reload_mem,0x1000,bs2_no_reload_site)
label(bs2_no_reload_return)

bs2_no_reload_mem:
  mov dword ptr [esi+0x510],9
  cvtsi2ss xmm0,dword ptr [esi+0x510]
  jmp bs2_no_reload_return

bs2_no_reload_site:
  jmp bs2_no_reload_mem
  nop 0x3
bs2_no_reload_return:

registersymbol(bs2_no_reload_site)

[DISABLE]
bs2_no_reload_site:
  db F3 0F 2A 86 10 05 00 00

unregistersymbol(bs2_no_reload_site)
dealloc(bs2_no_reload_mem)
