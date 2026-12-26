[ENABLE]
aobscanmodule(bs2_max_wallet_site,Bioshock2HD.exe,DB 86 B4 0C 00 00 83 EC)
assert(bs2_max_wallet_site,DB 86 B4 0C 00 00)
alloc(bs2_max_wallet_mem,0x1000,bs2_max_wallet_site)
label(bs2_max_wallet_return)

bs2_max_wallet_mem:
  mov dword ptr [esi+0xcb4],0x3e7
  fild dword ptr [esi+0xcb4]
  jmp bs2_max_wallet_return

bs2_max_wallet_site:
  jmp bs2_max_wallet_mem
  nop 0x1
bs2_max_wallet_return:

registersymbol(bs2_max_wallet_site)

[DISABLE]
bs2_max_wallet_site:
  db DB 86 B4 0C 00 00

unregistersymbol(bs2_max_wallet_site)
dealloc(bs2_max_wallet_mem)
