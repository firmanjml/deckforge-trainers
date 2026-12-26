[ENABLE]
aobscanmodule(sr_finisher_instant_cooldown_site,SaintsRow_DX12.exe,8B 40 70 85 C0 79 ?? 0F 57)
assert(sr_finisher_instant_cooldown_site,8B 40 70 85 C0)
alloc(sr_finisher_instant_cooldown_mem,0x1000,sr_finisher_instant_cooldown_site)
label(sr_finisher_instant_cooldown_return)

sr_finisher_instant_cooldown_mem:
  mov dword ptr [rax+0x70],0
  xor eax,eax
  jmp sr_finisher_instant_cooldown_return

sr_finisher_instant_cooldown_site:
  jmp sr_finisher_instant_cooldown_mem
sr_finisher_instant_cooldown_return:

registersymbol(sr_finisher_instant_cooldown_site)

[DISABLE]
sr_finisher_instant_cooldown_site:
  db 8B 40 70 85 C0

unregistersymbol(sr_finisher_instant_cooldown_site)
dealloc(sr_finisher_instant_cooldown_mem)
