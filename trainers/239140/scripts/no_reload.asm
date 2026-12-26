[ENABLE]
aobscanmodule(dl1_no_reload_scan,gamedll_x64_rwdi.dll,66 0F 6E 37 ?? ?? ?? ?? ?? ?? ?? ?? ?? FF 90 ?? ?? 00 00 66 0F 6E C0 0F 5B C0 F3 0F 5E)
aobscanregion(dl1_no_reload_site,dl1_no_reload_scan+0x13,dl1_no_reload_scan+0x19,66 0F 6E C0 0F 5B C0)
assert(dl1_no_reload_site,66 0F 6E C0 0F 5B C0)
alloc(dl1_no_reload_mem,0x1000,dl1_no_reload_site)
label(dl1_no_reload_return)

dl1_no_reload_mem:
  mov [rdi],eax
  movd xmm0,eax
  db 0F 5B C0 // cvtdq2ps xmm0,xmm0
  jmp dl1_no_reload_return

dl1_no_reload_site:
  jmp dl1_no_reload_mem
  nop 0x2
dl1_no_reload_return:

registersymbol(dl1_no_reload_site)

[DISABLE]
dl1_no_reload_site:
  db 66 0F 6E C0 0F 5B C0

unregistersymbol(dl1_no_reload_site)
dealloc(dl1_no_reload_mem)
