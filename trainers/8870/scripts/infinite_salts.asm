[ENABLE]
aobscanmodule(bsi_infinite_salts_scan,BioShockInfinite.exe,E8 ?? ?? ?? ?? C2 04 00 8B 41 58 C2 04 00)
aobscanregion(bsi_infinite_salts_site,bsi_infinite_salts_scan+0x8,bsi_infinite_salts_scan+0xD,8B 41 58 C2 04 00)
assert(bsi_infinite_salts_site,8B 41 58 C2 04 00)
alloc(bsi_infinite_salts_mem,0x1000,bsi_infinite_salts_site)
label(bsi_infinite_salts_return)

bsi_infinite_salts_mem:
  mov eax,0x64
  mov dword ptr [ecx+0x58],eax
  ret 4
  jmp bsi_infinite_salts_return

bsi_infinite_salts_site:
  jmp bsi_infinite_salts_mem
  nop 0x1
bsi_infinite_salts_return:

registersymbol(bsi_infinite_salts_site)

[DISABLE]
bsi_infinite_salts_site:
  db 8B 41 58 C2 04 00

unregistersymbol(bsi_infinite_salts_site)
dealloc(bsi_infinite_salts_mem)
