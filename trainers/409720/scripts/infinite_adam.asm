[ENABLE]
aobscanmodule(bs2_infinite_adam_site,Bioshock2HD.exe,8B 81 B8 0C 00 00 C3)
assert(bs2_infinite_adam_site,8B 81 B8 0C 00 00)
alloc(bs2_infinite_adam_mem,0x1000,bs2_infinite_adam_site)
label(bs2_infinite_adam_return)

bs2_infinite_adam_mem:
  mov eax,0x270f
  mov dword ptr [ecx+0xcb8],eax
  jmp bs2_infinite_adam_return

bs2_infinite_adam_site:
  jmp bs2_infinite_adam_mem
  nop 0x1
bs2_infinite_adam_return:

registersymbol(bs2_infinite_adam_site)

[DISABLE]
bs2_infinite_adam_site:
  db 8B 81 B8 0C 00 00

unregistersymbol(bs2_infinite_adam_site)
dealloc(bs2_infinite_adam_mem)
