[ENABLE]
aobscanmodule(di2_max_fury_gauge_site,DeadIsland-Win64-Shipping.exe,F3 0F 58 B8 80 00 00 00 F3 0F 5D ?? ?? ?? 00 00 E8)
assert(di2_max_fury_gauge_site,F3 0F 58 B8 80 00 00 00)
alloc(di2_max_fury_gauge_mem,0x1000,di2_max_fury_gauge_site)
label(di2_max_fury_gauge_return)
label(di2_max_fury_gauge_code)

di2_max_fury_gauge_mem:

di2_max_fury_gauge_code:
  push 0x4B18967F
  movss xmm7,[rsp]
  add rsp,0x8
  jmp di2_max_fury_gauge_return

di2_max_fury_gauge_site:
  jmp di2_max_fury_gauge_mem
  nop 0x3
di2_max_fury_gauge_return:
registersymbol(di2_max_fury_gauge_site)

[DISABLE]
di2_max_fury_gauge_site:
  db F3 0F 58 B8 80 00 00 00
unregistersymbol(di2_max_fury_gauge_site)
dealloc(di2_max_fury_gauge_mem)
