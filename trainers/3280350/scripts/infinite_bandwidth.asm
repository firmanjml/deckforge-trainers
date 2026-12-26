[ENABLE]
aobscanmodule(ds2_infinite_bandwidth_scan,DS2.exe,48 8B 0D ?? ?? ?? ?? ?? 89 ?? ?? ?? 8B ?? E8 ?? ?? ?? ?? ?? ?? ?? ?? ?? 41 89 04 24 48 83 C4 ??)
aobscanregion(ds2_infinite_bandwidth_site,ds2_infinite_bandwidth_scan+0x18,ds2_infinite_bandwidth_scan+0x1F,41 89 04 24 48 83 C4 ??)
assert(ds2_infinite_bandwidth_site,41 89 04 24 48 83 C4 ??)
alloc(ds2_infinite_bandwidth_mem,0x1000,ds2_infinite_bandwidth_site)
label(ds2_infinite_bandwidth_return)
label(ds2_infinite_bandwidth_saved)

ds2_infinite_bandwidth_mem:
  mov eax,0xF423F
  readmem(ds2_infinite_bandwidth_site,8)
  jmp ds2_infinite_bandwidth_return

ds2_infinite_bandwidth_saved:
  readmem(ds2_infinite_bandwidth_site,8)

ds2_infinite_bandwidth_site:
  jmp ds2_infinite_bandwidth_mem
  nop 0x3
ds2_infinite_bandwidth_return:

registersymbol(ds2_infinite_bandwidth_site)
registersymbol(ds2_infinite_bandwidth_saved)

[DISABLE]
ds2_infinite_bandwidth_site:
  readmem(ds2_infinite_bandwidth_saved,8)

unregistersymbol(ds2_infinite_bandwidth_saved)
unregistersymbol(ds2_infinite_bandwidth_site)
dealloc(ds2_infinite_bandwidth_mem)
