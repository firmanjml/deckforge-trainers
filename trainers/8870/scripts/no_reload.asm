[ENABLE]
aobscanmodule(bsi_no_reload_site,BioShockInfinite.exe,8B 86 C4 07 00 00 80 BE ?? ?? 00 00 00 75)
assert(bsi_no_reload_site,8B 86 C4 07 00 00)
alloc(bsi_no_reload_mem,0x1000,bsi_no_reload_site)
label(bsi_no_reload_return)

bsi_no_reload_mem:
  cvtss2si eax,dword ptr [esi+0x7d0]
  mov dword ptr [esi+0x7c4],eax
  jmp bsi_no_reload_return

bsi_no_reload_site:
  jmp bsi_no_reload_mem
  nop 0x1
bsi_no_reload_return:

registersymbol(bsi_no_reload_site)

[DISABLE]
bsi_no_reload_site:
  db 8B 86 C4 07 00 00

unregistersymbol(bsi_no_reload_site)
dealloc(bsi_no_reload_mem)
