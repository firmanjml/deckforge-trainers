[ENABLE]
aobscanmodule(di2_no_reload_site,DeadIsland-Win64-Shipping.exe,89 8B 04 01 00 00 85 ?? 75 ?? 38 ?? E1 00 00 00)
assert(di2_no_reload_site,89 8B 04 01 00 00)
alloc(di2_no_reload_mem,0x1000,di2_no_reload_site)
label(di2_no_reload_return)
label(di2_no_reload_code)

di2_no_reload_mem:

di2_no_reload_code:
  cvtss2si ecx,[rbx+0xEC]
  mov [rbx+0x104],ecx
  jmp di2_no_reload_return

di2_no_reload_site:
  jmp di2_no_reload_mem
  nop 0x1
di2_no_reload_return:
registersymbol(di2_no_reload_site)

[DISABLE]
di2_no_reload_site:
  db 89 8B 04 01 00 00
unregistersymbol(di2_no_reload_site)
dealloc(di2_no_reload_mem)
