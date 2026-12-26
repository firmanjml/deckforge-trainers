[ENABLE]
aobscanmodule(bs1_infinite_adam_site,BioshockHD.exe,8B 89 F4 0A 00 00 89 ?? 5D C2)
assert(bs1_infinite_adam_site,8B 89 F4 0A 00 00)
alloc(bs1_infinite_adam_mem,0x1000,bs1_infinite_adam_site)
label(bs1_infinite_adam_return)

bs1_infinite_adam_mem:
  mov dword ptr [ecx+0xaf4],0x270f
  mov ecx,dword ptr [ecx+0xaf4]
  jmp bs1_infinite_adam_return

bs1_infinite_adam_site:
  jmp bs1_infinite_adam_mem
  nop 0x1
bs1_infinite_adam_return:

registersymbol(bs1_infinite_adam_site)

[DISABLE]
bs1_infinite_adam_site:
  db 8B 89 F4 0A 00 00

unregistersymbol(bs1_infinite_adam_site)
dealloc(bs1_infinite_adam_mem)
