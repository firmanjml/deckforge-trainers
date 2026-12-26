[ENABLE]
aobscanmodule(ac4_stealth_mode_site,AC4BFSP.exe,80 7D FF 00 74 0A 5E B0 01)
assert(ac4_stealth_mode_site,80 7D FF 00 74 0A)
alloc(ac4_stealth_mode_mem,0x1000,ac4_stealth_mode_site)
label(ac4_stealth_mode_return)

ac4_stealth_mode_mem:
  mov byte ptr [ebp-1],0xf0
  cmp byte ptr [ebp-1],0
  jmp ac4_stealth_mode_return

ac4_stealth_mode_site:
  jmp ac4_stealth_mode_mem
  nop 0x1
ac4_stealth_mode_return:

registersymbol(ac4_stealth_mode_site)

[DISABLE]
ac4_stealth_mode_site:
  db 80 7D FF 00 74 0A

unregistersymbol(ac4_stealth_mode_site)
dealloc(ac4_stealth_mode_mem)
