[ENABLE]
aobscanmodule(fc6_supremo_no_cooldown_site,FC_m64d3d12.dll,F3 0F 10 8E ?? ?? 00 00 F2 0F 10 ?? ?? ?? 00 00 66 0F 5A ?? F3 0F 5C)
assert(fc6_supremo_no_cooldown_site,F3 0F 10 8E ?? ?? 00 00)
alloc(fc6_supremo_no_cooldown_mem,0x1000,fc6_supremo_no_cooldown_site)
label(fc6_supremo_no_cooldown_return)
label(fc6_supremo_no_cooldown_saved)

fc6_supremo_no_cooldown_mem:
  xorps xmm1,xmm1
  db F3 0F 11 8E // movss dword ptr [rsi], xmm1 <s1>
  readmem(fc6_supremo_no_cooldown_site+0x4,2)
  db 00 00
  jmp fc6_supremo_no_cooldown_return

fc6_supremo_no_cooldown_saved:
  readmem(fc6_supremo_no_cooldown_site,8)

fc6_supremo_no_cooldown_site:
  jmp fc6_supremo_no_cooldown_mem
  nop 0x3
fc6_supremo_no_cooldown_return:

registersymbol(fc6_supremo_no_cooldown_site)
registersymbol(fc6_supremo_no_cooldown_saved)

[DISABLE]
fc6_supremo_no_cooldown_site:
  readmem(fc6_supremo_no_cooldown_saved,8)

unregistersymbol(fc6_supremo_no_cooldown_saved)
unregistersymbol(fc6_supremo_no_cooldown_site)
dealloc(fc6_supremo_no_cooldown_mem)
