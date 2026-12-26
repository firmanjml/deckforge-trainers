[ENABLE]
aobscanmodule(cd_clock_site,CrimsonDesert.exe,?? ?? 11 ?? 2C 80 79 28 00 0F 84 ?? ?? 00 00 80 ?? 2B 00 0F 85 ?? ?? 00 00)
assert(cd_clock_site,?? ?? 11 ?? 2C)
alloc(cd_clock_mem,0x1000,cd_clock_site)
label(cd_clock_return)
label(cd_clock_saved)
label(cd_clock_object)

cd_clock_mem:
  mov [cd_clock_object],rcx
  readmem(cd_clock_site,5)
  jmp cd_clock_return

cd_clock_saved:
  readmem(cd_clock_site,5)

align 0x10
cd_clock_object:
  dq 0

cd_clock_site:
  jmp cd_clock_mem
cd_clock_return:

registersymbol(cd_clock_site)
registersymbol(cd_clock_saved)
registersymbol(cd_clock_object)

[DISABLE]
cd_clock_site:
  readmem(cd_clock_saved,5)

unregistersymbol(cd_clock_object)
unregistersymbol(cd_clock_saved)
unregistersymbol(cd_clock_site)
dealloc(cd_clock_mem)
