[ENABLE]
aobscanmodule(ac3_infinite_health_site,ACIII.exe,41 0F 4E C0 3B D0 66 0F 4E C2 66 89 ?? ?? ?? 00 00 85 ?? 79)
assert(ac3_infinite_health_site,41 0F 4E C0 3B D0)
alloc(ac3_infinite_health_mem,0x1000,ac3_infinite_health_site)
label(ac3_infinite_health_return)

ac3_infinite_health_mem:
  mov eax,0x270f
  cmp edx,eax
  jmp ac3_infinite_health_return

ac3_infinite_health_site:
  jmp ac3_infinite_health_mem
  nop 0x1
ac3_infinite_health_return:

registersymbol(ac3_infinite_health_site)

[DISABLE]
ac3_infinite_health_site:
  db 41 0F 4E C0 3B D0

unregistersymbol(ac3_infinite_health_site)
dealloc(ac3_infinite_health_mem)
