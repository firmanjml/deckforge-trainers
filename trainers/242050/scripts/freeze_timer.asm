[ENABLE]
aobscanmodule(ac4_freeze_timer_site,AC4BFSP.exe,8B 41 1C 8B 38 8B 70 04 8B 41 0C 8B 51 08 3B C6)
assert(ac4_freeze_timer_site,8B 41 1C 8B 38)
alloc(ac4_freeze_timer_mem,0x1000,ac4_freeze_timer_site)
label(ac4_freeze_timer_return)

ac4_freeze_timer_mem:
  mov eax,dword ptr [ecx+0x1c]
  mov edi,dword ptr [eax]
  add edi,0x1b0210
  mov dword ptr [ecx+8],edi
  mov edi,dword ptr [eax]
  jmp ac4_freeze_timer_return

ac4_freeze_timer_site:
  jmp ac4_freeze_timer_mem
ac4_freeze_timer_return:

registersymbol(ac4_freeze_timer_site)

[DISABLE]
ac4_freeze_timer_site:
  db 8B 41 1C 8B 38

unregistersymbol(ac4_freeze_timer_site)
dealloc(ac4_freeze_timer_mem)
