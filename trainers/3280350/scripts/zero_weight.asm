[ENABLE]
aobscanmodule(ds2_zero_weight_scan,DS2.exe,C5 FA 10 B6 ?? ?? 00 00 48 8D 34 C3 48 3B DE 74)
aobscanregion(ds2_zero_weight_site,ds2_zero_weight_scan+0x8,ds2_zero_weight_scan+0xE,48 8D 34 C3 48 3B DE)
assert(ds2_zero_weight_site,48 8D 34 C3 48 3B DE)
alloc(ds2_zero_weight_mem,0x1000,ds2_zero_weight_site)
label(ds2_zero_weight_return)
label(ds2_zero_weight_saved)

ds2_zero_weight_mem:
  xorps xmm6,xmm6
  lea rsi,[rbx+rax*8]
  cmp rax,rax
  jmp ds2_zero_weight_return

ds2_zero_weight_saved:
  readmem(ds2_zero_weight_site,7)

ds2_zero_weight_site:
  jmp ds2_zero_weight_mem
  nop 0x2
ds2_zero_weight_return:

registersymbol(ds2_zero_weight_site)
registersymbol(ds2_zero_weight_saved)

[DISABLE]
ds2_zero_weight_site:
  readmem(ds2_zero_weight_saved,7)

unregistersymbol(ds2_zero_weight_saved)
unregistersymbol(ds2_zero_weight_site)
dealloc(ds2_zero_weight_mem)
