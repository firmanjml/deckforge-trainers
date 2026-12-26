[ENABLE]
aobscanmodule(acbf_ship_clear_wanted_alternate_site,ACBlackFlag.exe,44 89 C3 89 D7 ?? ?? ?? E8 ?? ?? ?? ?? ?? 23 ?? 20)
assert(acbf_ship_clear_wanted_alternate_site,44 89 C3 89 D7)
alloc(acbf_ship_clear_wanted_alternate_mem,0x1000,acbf_ship_clear_wanted_alternate_site)
label(acbf_ship_clear_wanted_alternate_return)
label(acbf_ship_clear_wanted_alternate_saved)

acbf_ship_clear_wanted_alternate_mem:
  xor edx,edx
  readmem(acbf_ship_clear_wanted_alternate_site,5)
  jmp acbf_ship_clear_wanted_alternate_return

acbf_ship_clear_wanted_alternate_saved:
  readmem(acbf_ship_clear_wanted_alternate_site,5)

acbf_ship_clear_wanted_alternate_site:
  jmp acbf_ship_clear_wanted_alternate_mem
acbf_ship_clear_wanted_alternate_return:

registersymbol(acbf_ship_clear_wanted_alternate_site)
registersymbol(acbf_ship_clear_wanted_alternate_saved)

[DISABLE]
acbf_ship_clear_wanted_alternate_site:
  readmem(acbf_ship_clear_wanted_alternate_saved,5)

unregistersymbol(acbf_ship_clear_wanted_alternate_saved)
unregistersymbol(acbf_ship_clear_wanted_alternate_site)
dealloc(acbf_ship_clear_wanted_alternate_mem)
