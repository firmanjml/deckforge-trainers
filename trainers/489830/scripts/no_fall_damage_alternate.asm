[ENABLE]
aobscanmodule(tes_no_fall_damage_alternate_site,SkyrimSE.exe,0F 28 F0 0F 57 C9 0F 2F F1 0F 86 ?? ?? 00 00 ?? ?? 01 ?? 33 C0)
assert(tes_no_fall_damage_alternate_site,0F 28 F0 0F 57 C9)
alloc(tes_no_fall_damage_alternate_mem,0x1000,tes_no_fall_damage_alternate_site)
label(tes_no_fall_damage_alternate_return)
label(tes_no_fall_damage_alternate_saved)

tes_no_fall_damage_alternate_mem:
  xorps xmm0,xmm0
  movaps xmm6,xmm0
  xorps xmm1,xmm1
  jmp tes_no_fall_damage_alternate_return

tes_no_fall_damage_alternate_saved:
  readmem(tes_no_fall_damage_alternate_site,6)

tes_no_fall_damage_alternate_site:
  jmp tes_no_fall_damage_alternate_mem
  nop 0x1
tes_no_fall_damage_alternate_return:

registersymbol(tes_no_fall_damage_alternate_site)
registersymbol(tes_no_fall_damage_alternate_saved)

[DISABLE]
tes_no_fall_damage_alternate_site:
  readmem(tes_no_fall_damage_alternate_saved,6)

unregistersymbol(tes_no_fall_damage_alternate_saved)
unregistersymbol(tes_no_fall_damage_alternate_site)
dealloc(tes_no_fall_damage_alternate_mem)
