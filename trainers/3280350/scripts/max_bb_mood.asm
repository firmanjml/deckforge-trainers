[ENABLE]
aobscanmodule(ds2_max_bb_mood_site,DS2.exe,C5 FA 10 81 ?? ?? 00 00 C5 F8 2F 05 ?? ?? ?? ?? 72 ?? 81 ?? ?? ?? 00 00 ?? ?? ?? ?? 81 ?? ?? ?? 00 00)
assert(ds2_max_bb_mood_site,C5 FA 10 81 ?? ?? 00 00)
alloc(ds2_max_bb_mood_mem,0x1000,ds2_max_bb_mood_site)
label(ds2_max_bb_mood_return)
label(ds2_max_bb_mood_saved)

ds2_max_bb_mood_mem:
  xorps xmm0,xmm0
  db F3 0F 11 81 // movss dword ptr [rcx+stress offset],xmm0
  readmem(ds2_max_bb_mood_site+0x4,4)
  jmp ds2_max_bb_mood_return

ds2_max_bb_mood_saved:
  readmem(ds2_max_bb_mood_site,8)

ds2_max_bb_mood_site:
  jmp ds2_max_bb_mood_mem
  nop 0x3
ds2_max_bb_mood_return:

registersymbol(ds2_max_bb_mood_site)
registersymbol(ds2_max_bb_mood_saved)

[DISABLE]
ds2_max_bb_mood_site:
  readmem(ds2_max_bb_mood_saved,8)

unregistersymbol(ds2_max_bb_mood_saved)
unregistersymbol(ds2_max_bb_mood_site)
dealloc(ds2_max_bb_mood_mem)
