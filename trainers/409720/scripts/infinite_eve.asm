[ENABLE]
aobscanmodule(bs2_infinite_eve_site,Bioshock2HD.exe,D9 81 BC 0C 00 00 FF 40 0C 8B 45 0C D9 18)
assert(bs2_infinite_eve_site,D9 81 BC 0C 00 00)
alloc(bs2_infinite_eve_mem,0x1000,bs2_infinite_eve_site)
label(bs2_infinite_eve_return)

bs2_infinite_eve_mem:
  mov dword ptr [ecx+0xcbc],0x461c3c00
  fld dword ptr [ecx+0xcbc]
  jmp bs2_infinite_eve_return

bs2_infinite_eve_site:
  jmp bs2_infinite_eve_mem
  nop 0x1
bs2_infinite_eve_return:

registersymbol(bs2_infinite_eve_site)

[DISABLE]
bs2_infinite_eve_site:
  db D9 81 BC 0C 00 00

unregistersymbol(bs2_infinite_eve_site)
dealloc(bs2_infinite_eve_mem)
