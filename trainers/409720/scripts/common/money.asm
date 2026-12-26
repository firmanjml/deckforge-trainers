[ENABLE]
aobscanmodule(bs2_money_site,Bioshock2HD.exe,01 BE B0 0C 00 00 8B 8E B0 0C 00 00 79 ?? 33 C0)
assert(bs2_money_site,01 BE B0 0C 00 00)
alloc(bs2_money_mem,0x1000,bs2_money_site)
label(bs2_money_at_10)
label(bs2_money_at_2a)
label(bs2_money_return)
label(bs2_money_multiplier)

bs2_money_mem:
  cmp dword ptr [bs2_money_multiplier],0
  je bs2_money_at_10
  imul edi,dword ptr [bs2_money_multiplier]

bs2_money_at_10:
  mov eax,dword ptr [esi+0xcb0]
  add eax,edi
  cmp eax,0x3e7
  jle bs2_money_at_2a
  mov edi,0x3e7
  sub edi,dword ptr [esi+0xcb0]

bs2_money_at_2a:
  add dword ptr [esi+0xcb0],edi
  jmp bs2_money_return

align 0x10
bs2_money_multiplier:
  dd 0

bs2_money_site:
  jmp bs2_money_mem
  nop 0x1
bs2_money_return:

registersymbol(bs2_money_site)
registersymbol(bs2_money_multiplier)

[DISABLE]
bs2_money_site:
  db 01 BE B0 0C 00 00

unregistersymbol(bs2_money_multiplier)
unregistersymbol(bs2_money_site)
dealloc(bs2_money_mem)
