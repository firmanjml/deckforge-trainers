[ENABLE]
aobscanmodule(bs1_infinite_money_site,BioshockHD.exe,8B 89 EC 0A 00 00 89 ?? 5D C2)
assert(bs1_infinite_money_site,8B 89 EC 0A 00 00)
alloc(bs1_infinite_money_mem,0x1000,bs1_infinite_money_site)
label(bs1_infinite_money_return)

bs1_infinite_money_mem:
  mov dword ptr [ecx+0xaec],0x270f
  mov ecx,dword ptr [ecx+0xaec]
  jmp bs1_infinite_money_return

bs1_infinite_money_site:
  jmp bs1_infinite_money_mem
  nop 0x1
bs1_infinite_money_return:

registersymbol(bs1_infinite_money_site)

[DISABLE]
bs1_infinite_money_site:
  db 8B 89 EC 0A 00 00

unregistersymbol(bs1_infinite_money_site)
dealloc(bs1_infinite_money_mem)
