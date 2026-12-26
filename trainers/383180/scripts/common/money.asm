[ENABLE]
aobscanmodule(dir_money_site,gamedll_x64_rwdi.dll,01 BB C8 0B 00 00 01 BB ?? ?? 00 00)
assert(dir_money_site,01 BB C8 0B 00 00)
alloc(dir_money_mem,0x1000,dir_money_site)
label(dir_money_at_22)
label(dir_money_at_37)
label(dir_money_return)
label(dir_infinite_money)
label(dir_money_multiplier)

dir_money_mem:
  cmp dword ptr [dir_infinite_money],1
  jne dir_money_at_22
  cmp dword ptr [rbx+0xbc8],0x98967f
  jge dir_money_at_22
  mov edi,0x98967f
  sub edi,dword ptr [rbx+0xbc8]
  jmp dir_money_at_37

dir_money_at_22:
  cmp dword ptr [dir_money_multiplier],0
  je dir_money_at_37
  cmp edi,0
  jle dir_money_at_37
  imul edi,dword ptr [dir_money_multiplier]

dir_money_at_37:
  add dword ptr [rbx+0xbc8],edi
  jmp dir_money_return

align 0x10
dir_infinite_money:
  dd 0

dir_money_multiplier:
  dd 0

dir_money_site:
  jmp dir_money_mem
  nop 0x1
dir_money_return:

registersymbol(dir_money_site)
registersymbol(dir_infinite_money)
registersymbol(dir_money_multiplier)

[DISABLE]
dir_money_site:
  db 01 BB C8 0B 00 00

unregistersymbol(dir_money_multiplier)
unregistersymbol(dir_infinite_money)
unregistersymbol(dir_money_site)
dealloc(dir_money_mem)
