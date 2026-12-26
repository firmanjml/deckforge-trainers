[ENABLE]
aobscanmodule(ac3_no_reload_scan,ACIII.exe,8B 4F 08 8B 57 0C 83 C0 F6)
aobscanregion(ac3_no_reload_site,ac3_no_reload_scan+0x3,ac3_no_reload_scan+0x8,8B 57 0C 83 C0 F6)
assert(ac3_no_reload_site,8B 57 0C 83 C0 F6)
alloc(ac3_no_reload_mem,0x1000,ac3_no_reload_site)
label(ac3_no_reload_return)

ac3_no_reload_mem:
  mov edx,dword ptr [rdi+0xc]
  mov dword ptr [rdi+8],edx
  add eax,-0xa
  jmp ac3_no_reload_return

ac3_no_reload_site:
  jmp ac3_no_reload_mem
  nop 0x1
ac3_no_reload_return:

registersymbol(ac3_no_reload_site)

[DISABLE]
ac3_no_reload_site:
  db 8B 57 0C 83 C0 F6

unregistersymbol(ac3_no_reload_site)
dealloc(ac3_no_reload_mem)
