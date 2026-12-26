[ENABLE]
aobscanmodule(bs1_adam_site,BioshockHD.exe,01 86 F4 0A 00 00 8B 8E F4 0A 00 00)
assert(bs1_adam_site,01 86 F4 0A 00 00)
alloc(bs1_adam_mem,0x1000,bs1_adam_site)
label(bs1_adam_at_10)
label(bs1_adam_return)
label(bs1_adam_multiplier)

bs1_adam_mem:
  cmp dword ptr [bs1_adam_multiplier],0
  je bs1_adam_at_10
  imul eax,dword ptr [bs1_adam_multiplier]

bs1_adam_at_10:
  add dword ptr [esi+0xaf4],eax
  jmp bs1_adam_return

align 0x10
bs1_adam_multiplier:
  dd 0

bs1_adam_site:
  jmp bs1_adam_mem
  nop 0x1
bs1_adam_return:

registersymbol(bs1_adam_site)
registersymbol(bs1_adam_multiplier)

[DISABLE]
bs1_adam_site:
  db 01 86 F4 0A 00 00

unregistersymbol(bs1_adam_multiplier)
unregistersymbol(bs1_adam_site)
dealloc(bs1_adam_mem)
