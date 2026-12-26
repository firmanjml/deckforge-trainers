[ENABLE]
aobscanmodule(sht_no_reload_scan,Townfall-Win64-Shipping.exe,78 ?? 2B 02 3B F0 0F 4F F0 85 ?? 75)
aobscanregion(sht_no_reload_site,sht_no_reload_scan+0x2,sht_no_reload_scan+0x8,2B 02 3B F0 0F 4F F0)
assert(sht_no_reload_site,2B 02 3B F0 0F 4F F0)
alloc(sht_no_reload_mem,0x1000,sht_no_reload_site)
label(sht_no_reload_code)
label(sht_no_reload_return)
label(sht_no_reload_saved)

sht_no_reload_mem:
  test esi,esi
  jns sht_no_reload_code
  sub [rdx],esi

sht_no_reload_code:
  readmem(sht_no_reload_site,7)
  jmp sht_no_reload_return

sht_no_reload_saved:
  readmem(sht_no_reload_site,7)

sht_no_reload_site:
  jmp sht_no_reload_mem
  nop 0x2
sht_no_reload_return:

registersymbol(sht_no_reload_site)
registersymbol(sht_no_reload_saved)

[DISABLE]
sht_no_reload_site:
  readmem(sht_no_reload_saved,7)

unregistersymbol(sht_no_reload_saved)
unregistersymbol(sht_no_reload_site)
dealloc(sht_no_reload_mem)
