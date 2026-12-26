[ENABLE]
aobscanmodule(tes_no_fall_damage_site,SkyrimSE.exe,0F 28 F0 0F 57 C9 0F 2F F1 76 ?? ?? ?? 01 ?? 33 C0)
assert(tes_no_fall_damage_site,0F 28 F0 0F 57 C9)
alloc(tes_no_fall_damage_mem,0x1000,tes_no_fall_damage_site)
label(tes_no_fall_damage_return)
label(tes_no_fall_damage_saved)

tes_no_fall_damage_mem:
  xorps xmm0,xmm0
  movaps xmm6,xmm0
  xorps xmm1,xmm1
  jmp tes_no_fall_damage_return

tes_no_fall_damage_saved:
  readmem(tes_no_fall_damage_site,6)

tes_no_fall_damage_site:
  jmp tes_no_fall_damage_mem
  nop 0x1
tes_no_fall_damage_return:

registersymbol(tes_no_fall_damage_site)
registersymbol(tes_no_fall_damage_saved)

[DISABLE]
tes_no_fall_damage_site:
  readmem(tes_no_fall_damage_saved,6)

unregistersymbol(tes_no_fall_damage_saved)
unregistersymbol(tes_no_fall_damage_site)
dealloc(tes_no_fall_damage_mem)
