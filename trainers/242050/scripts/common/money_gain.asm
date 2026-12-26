[ENABLE]
aobscanmodule(ac4_money_gain_site,AC4BFSP.exe,03 4D 08 3B C8 76 ?? 89 46 0C)
assert(ac4_money_gain_site,03 4D 08 3B C8)
alloc(ac4_money_gain_mem,0x1000,ac4_money_gain_site)
label(ac4_money_gain_at_23)
label(ac4_money_gain_return)
label(ac4_money_multiplier)

ac4_money_gain_mem:
  cmp dword ptr [ac4_money_item],esi
  jne ac4_money_gain_at_23
  cmp dword ptr [ebp+8],0
  jle ac4_money_gain_at_23
  cmp dword ptr [ac4_money_multiplier],0
  je ac4_money_gain_at_23
  fild dword ptr [ebp+8]
  fmul dword ptr [ac4_money_multiplier]
  fistp dword ptr [ebp+8]

ac4_money_gain_at_23:
  add ecx,dword ptr [ebp+8]
  cmp ecx,eax
  jmp ac4_money_gain_return

align 0x10
ac4_money_multiplier:
  dd 0

ac4_money_gain_site:
  jmp ac4_money_gain_mem
ac4_money_gain_return:

registersymbol(ac4_money_gain_site)
registersymbol(ac4_money_multiplier)

[DISABLE]
ac4_money_gain_site:
  db 03 4D 08 3B C8

unregistersymbol(ac4_money_multiplier)
unregistersymbol(ac4_money_gain_site)
dealloc(ac4_money_gain_mem)
