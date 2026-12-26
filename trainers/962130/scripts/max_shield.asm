[ENABLE]
aobscanmodule(grd_max_shield_site,Maine-Win64-Shipping.exe,F3 0F 10 83 ?? ?? 00 00 F3 0F 5E C6 0F 28 ?? 24 ?? 48 83 C4 ?? ?? C3)
assert(grd_max_shield_site,F3 0F 10 83 ?? ?? 00 00)
alloc(grd_max_shield_mem,0x1000,grd_max_shield_site)
label(grd_max_shield_return)
label(grd_max_shield_saved)

grd_max_shield_mem:
  xorps xmm0,xmm0
  db F3 0F 11 83 // movss dword ptr [rbx], xmm0 <s1>
  readmem(grd_max_shield_site+0x4,2)
  db 00 00
  jmp grd_max_shield_return

grd_max_shield_saved:
  readmem(grd_max_shield_site,8)

grd_max_shield_site:
  jmp grd_max_shield_mem
  nop 0x3
grd_max_shield_return:

registersymbol(grd_max_shield_site)
registersymbol(grd_max_shield_saved)

[DISABLE]
grd_max_shield_site:
  readmem(grd_max_shield_saved,8)

unregistersymbol(grd_max_shield_saved)
unregistersymbol(grd_max_shield_site)
dealloc(grd_max_shield_mem)
