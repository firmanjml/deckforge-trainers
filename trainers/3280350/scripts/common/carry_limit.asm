[ENABLE]
aobscanmodule(ds2_carry_limit_site,DS2.exe,C5 FA 10 96 ?? ?? 00 00 C5 ?? 5F ?? ?? ?? ?? ?? C5 FA 11 ?? ?? ?? ?? ?? ?? 80 ?? ?? ?? 00 00 00 74)
assert(ds2_carry_limit_site,C5 FA 10 96 ?? ?? 00 00)
alloc(ds2_carry_limit_mem,0x1000,ds2_carry_limit_site)
label(ds2_carry_limit_code)
label(ds2_carry_limit_return)
label(ds2_carry_limit_saved)
label(ds2_weight_limit)

ds2_carry_limit_mem:
  cmp dword ptr [ds2_weight_limit],0
  jle ds2_carry_limit_code
  movss xmm2,dword ptr [ds2_weight_limit]
  db F3 0F 11 96 // movss dword ptr [rsi+limit offset],xmm2
  readmem(ds2_carry_limit_site+0x4,4)

ds2_carry_limit_code:
  readmem(ds2_carry_limit_site,8)
  jmp ds2_carry_limit_return

ds2_carry_limit_saved:
  readmem(ds2_carry_limit_site,8)

align 0x10
ds2_weight_limit:
  dd 0

ds2_carry_limit_site:
  jmp ds2_carry_limit_mem
  nop 0x3
ds2_carry_limit_return:

registersymbol(ds2_carry_limit_site)
registersymbol(ds2_carry_limit_saved)
registersymbol(ds2_weight_limit)

[DISABLE]
ds2_carry_limit_site:
  readmem(ds2_carry_limit_saved,8)

unregistersymbol(ds2_weight_limit)
unregistersymbol(ds2_carry_limit_saved)
unregistersymbol(ds2_carry_limit_site)
dealloc(ds2_carry_limit_mem)
