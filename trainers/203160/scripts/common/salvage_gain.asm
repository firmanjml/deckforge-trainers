[ENABLE]
aobscanmodule(tr_salvage_gain_site,TombRaider.exe,66 8B 00 66 03 C7 0F B7 ?? 8B)
assert(tr_salvage_gain_site,66 8B 00 66 03 C7)
alloc(tr_salvage_gain_mem,0x1000,tr_salvage_gain_site)
label(tr_salvage_gain_code)
label(tr_salvage_gain_return)
label(tr_salvage_gain_saved)
label(tr_salvage_multiplier)

tr_salvage_gain_mem:
  cmp dword ptr [eax-4],0x8720EBCE // salvage
  jne tr_salvage_gain_code
  cmp dword ptr [tr_salvage_multiplier],0
  je tr_salvage_gain_code
  movzx edi,di
  test edi,edi
  jle tr_salvage_gain_code
  push edi
  fild dword ptr [esp]
  fmul dword ptr [tr_salvage_multiplier]
  fistp dword ptr [esp]
  pop edi

tr_salvage_gain_code:
  readmem(tr_salvage_gain_site,6)
  jmp tr_salvage_gain_return

tr_salvage_gain_saved:
  readmem(tr_salvage_gain_site,6)

align 0x10
tr_salvage_multiplier:
  dd 0

tr_salvage_gain_site:
  jmp tr_salvage_gain_mem
  nop 0x1
tr_salvage_gain_return:

registersymbol(tr_salvage_gain_site)
registersymbol(tr_salvage_gain_saved)
registersymbol(tr_salvage_multiplier)

[DISABLE]
tr_salvage_gain_site:
  readmem(tr_salvage_gain_saved,6)

unregistersymbol(tr_salvage_multiplier)
unregistersymbol(tr_salvage_gain_saved)
unregistersymbol(tr_salvage_gain_site)
dealloc(tr_salvage_gain_mem)
