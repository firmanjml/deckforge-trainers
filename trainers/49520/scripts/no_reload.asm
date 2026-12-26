[ENABLE]
aobscanmodule(bl2_no_reload_site,Borderlands2.exe,8B 86 28 0A 00 00 ?? ?? 8B 96 D4 09 00 00)
assert(bl2_no_reload_site,8B 86 28 0A 00 00)
alloc(bl2_no_reload_mem,0x1000,bl2_no_reload_site)
label(bl2_no_reload_return)

bl2_no_reload_mem:
  mov dword ptr [esi+0xa08],0x63
  mov dword ptr [esi+0xa28],0x63
  mov eax,dword ptr [esi+0xa28]
  jmp bl2_no_reload_return

bl2_no_reload_site:
  jmp bl2_no_reload_mem
  nop 0x1
bl2_no_reload_return:

registersymbol(bl2_no_reload_site)

[DISABLE]
bl2_no_reload_site:
  db 8B 86 28 0A 00 00

unregistersymbol(bl2_no_reload_site)
dealloc(bl2_no_reload_mem)
