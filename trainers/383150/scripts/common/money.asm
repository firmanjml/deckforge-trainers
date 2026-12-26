[ENABLE]
aobscanmodule(di_money_site,gamedll_x64_rwdi.dll,01 BB C8 0B 00 00 01 BB ?? ?? 00 00)
assert(di_money_site,01 BB C8 0B 00 00)
alloc(di_money_mem,0x1000,di_money_site)
label(di_money_at_22)
label(di_money_at_37)
label(di_money_return)
label(di_infinite_money)
label(di_money_multiplier)

di_money_mem:
  cmp dword ptr [di_infinite_money],1
  jne di_money_at_22
  cmp dword ptr [rbx+0xbc8],0x98967f
  jge di_money_at_22
  mov edi,0x98967f
  sub edi,dword ptr [rbx+0xbc8]
  jmp di_money_at_37

di_money_at_22:
  cmp dword ptr [di_money_multiplier],0
  je di_money_at_37
  cmp edi,0
  jle di_money_at_37
  imul edi,dword ptr [di_money_multiplier]

di_money_at_37:
  add dword ptr [rbx+0xbc8],edi
  jmp di_money_return

align 0x10
di_infinite_money:
  dd 0

di_money_multiplier:
  dd 0

di_money_site:
  jmp di_money_mem
  nop 0x1
di_money_return:

registersymbol(di_money_site)
registersymbol(di_infinite_money)
registersymbol(di_money_multiplier)

[DISABLE]
di_money_site:
  db 01 BB C8 0B 00 00

unregistersymbol(di_money_multiplier)
unregistersymbol(di_infinite_money)
unregistersymbol(di_money_site)
dealloc(di_money_mem)
