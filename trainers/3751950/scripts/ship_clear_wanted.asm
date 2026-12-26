[ENABLE]
aobscanmodule(acbf_ship_clear_wanted_scan,ACBlackFlag.exe,48 89 ?? 89 D7 44 89 C5 E8 ?? ?? ?? ?? ?? ?? ?? 23 ?? 20)
aobscanregion(acbf_ship_clear_wanted_site,acbf_ship_clear_wanted_scan+0x3,acbf_ship_clear_wanted_scan+0x7,89 D7 44 89 C5)
assert(acbf_ship_clear_wanted_site,89 D7 44 89 C5)
alloc(acbf_ship_clear_wanted_mem,0x1000,acbf_ship_clear_wanted_site)
label(acbf_ship_clear_wanted_return)
label(acbf_ship_clear_wanted_saved)

acbf_ship_clear_wanted_mem:
  xor edx,edx
  readmem(acbf_ship_clear_wanted_site,5)
  jmp acbf_ship_clear_wanted_return

acbf_ship_clear_wanted_saved:
  readmem(acbf_ship_clear_wanted_site,5)

acbf_ship_clear_wanted_site:
  jmp acbf_ship_clear_wanted_mem
acbf_ship_clear_wanted_return:

registersymbol(acbf_ship_clear_wanted_site)
registersymbol(acbf_ship_clear_wanted_saved)

[DISABLE]
acbf_ship_clear_wanted_site:
  readmem(acbf_ship_clear_wanted_saved,5)

unregistersymbol(acbf_ship_clear_wanted_saved)
unregistersymbol(acbf_ship_clear_wanted_site)
dealloc(acbf_ship_clear_wanted_mem)
