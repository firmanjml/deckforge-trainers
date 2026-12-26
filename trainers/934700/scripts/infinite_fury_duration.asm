[ENABLE]
aobscanmodule(di2_infinite_fury_duration_site,DeadIsland-Win64-Shipping.exe,F3 0F 5C F1 F3 0F 5F ?? 08 ?? ?? ?? E8 ?? ?? ?? ?? F3 0F 11)
assert(di2_infinite_fury_duration_site,F3 0F 5C F1 F3 0F 5F ?? 08)
alloc(di2_infinite_fury_duration_mem,0x1000,di2_infinite_fury_duration_site)
label(di2_infinite_fury_duration_return)
label(di2_infinite_fury_duration_saved)
label(di2_infinite_fury_duration_code)

di2_infinite_fury_duration_mem:

di2_infinite_fury_duration_code:
  push 0x3F800000
  movss xmm6,[rsp]
  add rsp,0x8
  maxss xmm6,[rcx+0x8]
  jmp di2_infinite_fury_duration_return

di2_infinite_fury_duration_saved:
  readmem(di2_infinite_fury_duration_site,9)

di2_infinite_fury_duration_site:
  jmp di2_infinite_fury_duration_mem
  nop 0x4
di2_infinite_fury_duration_return:
registersymbol(di2_infinite_fury_duration_site)
registersymbol(di2_infinite_fury_duration_saved)

[DISABLE]
di2_infinite_fury_duration_site:
  readmem(di2_infinite_fury_duration_saved,9)
unregistersymbol(di2_infinite_fury_duration_saved)
unregistersymbol(di2_infinite_fury_duration_site)
dealloc(di2_infinite_fury_duration_mem)
