[ENABLE]
aobscanmodule(bl2_infinite_mission_timer_site,Borderlands2.exe,F3 0F 10 44 18 04 F3 0F 5C 45 08 F3 0F 11 44 18 04 8B 47 04)
assert(bl2_infinite_mission_timer_site,F3 0F 10 44 18 04)
alloc(bl2_infinite_mission_timer_mem,0x1000,bl2_infinite_mission_timer_site)
label(bl2_infinite_mission_timer_return)

bl2_infinite_mission_timer_mem:
  mov dword ptr [eax+ebx+4],0x4415c000
  movss xmm0,dword ptr [eax+ebx+4]
  jmp bl2_infinite_mission_timer_return

bl2_infinite_mission_timer_site:
  jmp bl2_infinite_mission_timer_mem
  nop 0x1
bl2_infinite_mission_timer_return:

registersymbol(bl2_infinite_mission_timer_site)

[DISABLE]
bl2_infinite_mission_timer_site:
  db F3 0F 10 44 18 04

unregistersymbol(bl2_infinite_mission_timer_site)
dealloc(bl2_infinite_mission_timer_mem)
