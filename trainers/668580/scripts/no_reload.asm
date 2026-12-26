[ENABLE]
aobscanmodule(ah_no_reload_site,AtomicHeart-Win64-Shipping.exe,8B 99 ?? ?? 00 00 EB ?? 8B ?? ?? ?? 00 00 84 ?? 74 ?? 48 83 B9 ?? ?? 00 00 00)
assert(ah_no_reload_site,8B 99 ?? ?? 00 00)
alloc(ah_no_reload_mem,0x1000,ah_no_reload_site)
label(ah_no_reload_return)
label(ah_no_reload_saved)
label(ah_no_reload_code)

ah_no_reload_mem:

ah_no_reload_code:
  mov ebx,#99
  db 89 99 // mov [rcx+s2],ebx
  readmem(ah_no_reload_site+0x2,4)
  jmp ah_no_reload_return

ah_no_reload_saved:
  readmem(ah_no_reload_site,6)

ah_no_reload_site:
  jmp ah_no_reload_mem
  nop 0x1
ah_no_reload_return:
registersymbol(ah_no_reload_site)
registersymbol(ah_no_reload_saved)

[DISABLE]
ah_no_reload_site:
  readmem(ah_no_reload_saved,6)
unregistersymbol(ah_no_reload_saved)
unregistersymbol(ah_no_reload_site)
dealloc(ah_no_reload_mem)
