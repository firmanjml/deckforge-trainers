[ENABLE]
aobscanmodule(bs2_infinite_money_site,Bioshock2HD.exe,8B 89 B0 0C 00 00 89 ?? 5D C2 ?? 00)
assert(bs2_infinite_money_site,8B 89 B0 0C 00 00)
alloc(bs2_infinite_money_mem,0x1000,bs2_infinite_money_site)
label(bs2_infinite_money_return)

bs2_infinite_money_mem:
  mov dword ptr [ecx+0xcb0],0x3e7
  mov ecx,dword ptr [ecx+0xcb0]
  jmp bs2_infinite_money_return

bs2_infinite_money_site:
  jmp bs2_infinite_money_mem
  nop 0x1
bs2_infinite_money_return:

registersymbol(bs2_infinite_money_site)

[DISABLE]
bs2_infinite_money_site:
  db 8B 89 B0 0C 00 00

unregistersymbol(bs2_infinite_money_site)
dealloc(bs2_infinite_money_mem)
