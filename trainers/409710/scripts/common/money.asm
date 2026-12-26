[ENABLE]
aobscanmodule(bs1_money_site,BioshockHD.exe,01 86 EC 0A 00 00 8B 8E EC 0A 00 00 8B 86)
assert(bs1_money_site,01 86 EC 0A 00 00)
alloc(bs1_money_mem,0x1000,bs1_money_site)
label(bs1_money_at_10)
label(bs1_money_return)
label(bs1_money_multiplier)

bs1_money_mem:
  cmp dword ptr [bs1_money_multiplier],0
  je bs1_money_at_10
  imul eax,dword ptr [bs1_money_multiplier]

bs1_money_at_10:
  add dword ptr [esi+0xaec],eax
  jmp bs1_money_return

align 0x10
bs1_money_multiplier:
  dd 0

bs1_money_site:
  jmp bs1_money_mem
  nop 0x1
bs1_money_return:

registersymbol(bs1_money_site)
registersymbol(bs1_money_multiplier)

[DISABLE]
bs1_money_site:
  db 01 86 EC 0A 00 00

unregistersymbol(bs1_money_multiplier)
unregistersymbol(bs1_money_site)
dealloc(bs1_money_mem)
