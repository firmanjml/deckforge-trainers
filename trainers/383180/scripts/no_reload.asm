[ENABLE]
aobscanmodule(dir_no_reload_site,gamedll_x64_rwdi.dll,8B 48 50 89 8B 40 01 00 00 48 83)
assert(dir_no_reload_site,8B 48 50 89 8B 40 01 00 00)
alloc(dir_no_reload_mem,0x1000,dir_no_reload_site)
label(dir_no_reload_return)

dir_no_reload_mem:
  mov ecx,0x63
  mov dword ptr [rax+0x50],ecx
  mov dword ptr [rbx+0x140],ecx
  jmp dir_no_reload_return

dir_no_reload_site:
  jmp dir_no_reload_mem
  nop 0x4
dir_no_reload_return:

registersymbol(dir_no_reload_site)

[DISABLE]
dir_no_reload_site:
  db 8B 48 50 89 8B 40 01 00 00

unregistersymbol(dir_no_reload_site)
dealloc(dir_no_reload_mem)
