[ENABLE]
aobscanmodule(bs1_max_wallet_site,BioshockHD.exe,8B B3 F0 0A 00 00 2B B3 EC 0A 00 00)
assert(bs1_max_wallet_site,8B B3 F0 0A 00 00)
alloc(bs1_max_wallet_mem,0x1000,bs1_max_wallet_site)
label(bs1_max_wallet_return)

bs1_max_wallet_mem:
  mov esi,0x270f
  mov dword ptr [ebx+0xaf0],esi
  jmp bs1_max_wallet_return

bs1_max_wallet_site:
  jmp bs1_max_wallet_mem
  nop 0x1
bs1_max_wallet_return:

registersymbol(bs1_max_wallet_site)

[DISABLE]
bs1_max_wallet_site:
  db 8B B3 F0 0A 00 00

unregistersymbol(bs1_max_wallet_site)
dealloc(bs1_max_wallet_mem)
