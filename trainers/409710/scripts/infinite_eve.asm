[ENABLE]
aobscanmodule(bs1_infinite_eve_site,BioshockHD.exe,D9 81 F8 0A 00 00 FF 40 0C 8B 45 0C D9 18)
assert(bs1_infinite_eve_site,D9 81 F8 0A 00 00)
alloc(bs1_infinite_eve_mem,0x1000,bs1_infinite_eve_site)
label(bs1_infinite_eve_return)

bs1_infinite_eve_mem:
  mov dword ptr [ecx+0xaf8],0x461c3c00
  fld dword ptr [ecx+0xaf8]
  jmp bs1_infinite_eve_return

bs1_infinite_eve_site:
  jmp bs1_infinite_eve_mem
  nop 0x1
bs1_infinite_eve_return:

registersymbol(bs1_infinite_eve_site)

[DISABLE]
bs1_infinite_eve_site:
  db D9 81 F8 0A 00 00

unregistersymbol(bs1_infinite_eve_site)
dealloc(bs1_infinite_eve_mem)
