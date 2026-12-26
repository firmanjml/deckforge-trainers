[ENABLE]
aobscanmodule(bs2_adam_site,Bioshock2HD.exe,01 BE B8 0C 00 00 8B 8E B8 0C 00 00 79 ?? 33 C0)
assert(bs2_adam_site,01 BE B8 0C 00 00)
alloc(bs2_adam_mem,0x1000,bs2_adam_site)
label(bs2_adam_at_10)
label(bs2_adam_return)
label(bs2_adam_multiplier)

bs2_adam_mem:
  cmp dword ptr [bs2_adam_multiplier],0
  je bs2_adam_at_10
  imul edi,dword ptr [bs2_adam_multiplier]

bs2_adam_at_10:
  add dword ptr [esi+0xcb8],edi
  jmp bs2_adam_return

align 0x10
bs2_adam_multiplier:
  dd 0

bs2_adam_site:
  jmp bs2_adam_mem
  nop 0x1
bs2_adam_return:

registersymbol(bs2_adam_site)
registersymbol(bs2_adam_multiplier)

[DISABLE]
bs2_adam_site:
  db 01 BE B8 0C 00 00

unregistersymbol(bs2_adam_multiplier)
unregistersymbol(bs2_adam_site)
dealloc(bs2_adam_mem)
