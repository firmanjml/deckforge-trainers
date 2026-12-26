[ENABLE]
aobscanmodule(di_no_reload_site,gamedll_x64_rwdi.dll,8B 48 50 89 8B 40 01 00 00 48 83)
assert(di_no_reload_site,8B 48 50 89 8B 40 01 00 00)
alloc(di_no_reload_mem,0x1000,di_no_reload_site)
label(di_no_reload_return)

di_no_reload_mem:
  mov ecx,0x63
  mov dword ptr [rax+0x50],ecx
  mov dword ptr [rbx+0x140],ecx
  jmp di_no_reload_return

di_no_reload_site:
  jmp di_no_reload_mem
  nop 0x4
di_no_reload_return:

registersymbol(di_no_reload_site)

[DISABLE]
di_no_reload_site:
  db 8B 48 50 89 8B 40 01 00 00

unregistersymbol(di_no_reload_site)
dealloc(di_no_reload_mem)
