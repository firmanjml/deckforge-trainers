[ENABLE]
aobscanmodule(rdr_health_site,RDR.exe,F3 0F 10 40 20 F3 0F 5E ?? 1C 0F 28 ?? F3 0F 5C ?? 0F 2F ?? 72)
assert(rdr_health_site,F3 0F 10 40 20)
alloc(rdr_health_mem,0x1000,rdr_health_site)
label(rdr_health_code)
label(rdr_health_return)
label(rdr_health_saved)
label(rdr_player_stats)
label(rdr_infinite_health)
label(rdr_god_mode)
aobscanmodule(rdr_melee_guard_site,RDR.exe,FF 90 ?? ?? 00 00 84 C0 0F 84 ?? ?? 00 00 F6 83 ?? ?? 00 00 01 0F 84 ?? ?? 00 00 48 8B 46 ?? ?? 8B ?? ?? ?? 00 00)
assert(rdr_melee_guard_site,FF 90 ?? ?? 00 00)
alloc(rdr_melee_guard_mem,0x1000,rdr_melee_guard_site)
label(rdr_melee_guard_code)
label(rdr_melee_guard_return)
label(rdr_melee_guard_saved)
aobscanmodule(rdr_ranged_guard_site,RDR.exe,48 8B 59 ?? 48 85 DB 0F 84 ?? ?? 00 00 ?? F6 ?? ?? ?? ?? 00 00 08 0F 85 ?? ?? 00 00)
assert(rdr_ranged_guard_site,48 8B 59 ?? 48 85 DB)
alloc(rdr_ranged_guard_mem,0x1000,rdr_ranged_guard_site)
label(rdr_ranged_guard_code)
label(rdr_ranged_guard_end)
label(rdr_ranged_guard_return)
label(rdr_ranged_guard_saved)

rdr_health_mem:
  push rdx
  mov rdx,[rax+0x10]
  mov [rdr_player_stats],rdx
  mov edx,[rdr_infinite_health]
  or edx,[rdr_god_mode]
  cmp edx,1
  jne rdr_health_code
  mov dword ptr [rax+0x20],0x4CBEBC20 // 99999999.0

rdr_health_code:
  pop rdx
  movss xmm0,dword ptr [rax+0x20]
  jmp rdr_health_return

rdr_health_saved:
  readmem(rdr_health_site,5)

align 0x10
rdr_player_stats:
  dq 0

rdr_infinite_health:
  dd 0

rdr_god_mode:
  dd 0


rdr_melee_guard_mem:
  readmem(rdr_melee_guard_site,6)
  cmp dword ptr [rdr_god_mode],1
  jne rdr_melee_guard_code
  cmp [rdr_player_stats],rsi
  jne rdr_melee_guard_code
  xor al,al

rdr_melee_guard_code:
  jmp rdr_melee_guard_return

rdr_melee_guard_saved:
  readmem(rdr_melee_guard_site,6)


rdr_ranged_guard_mem:
  db 48 8B 59 // mov rbx,[rcx+target offset]
  readmem(rdr_ranged_guard_site+0x3,1)
  cmp dword ptr [rdr_god_mode],1
  jne rdr_ranged_guard_code
  cmp [rdr_player_stats],rbx
  je rdr_ranged_guard_end

rdr_ranged_guard_code:
  test rbx,rbx

rdr_ranged_guard_end:
  jmp rdr_ranged_guard_return

rdr_ranged_guard_saved:
  readmem(rdr_ranged_guard_site,7)

rdr_health_site:
  jmp rdr_health_mem
rdr_health_return:

rdr_melee_guard_site:
  jmp rdr_melee_guard_mem
  nop 0x1
rdr_melee_guard_return:

rdr_ranged_guard_site:
  jmp rdr_ranged_guard_mem
  nop 0x2
rdr_ranged_guard_return:

registersymbol(rdr_health_site)
registersymbol(rdr_health_saved)
registersymbol(rdr_player_stats)
registersymbol(rdr_infinite_health)
registersymbol(rdr_god_mode)
registersymbol(rdr_melee_guard_site)
registersymbol(rdr_melee_guard_saved)
registersymbol(rdr_ranged_guard_site)
registersymbol(rdr_ranged_guard_saved)

[DISABLE]
rdr_health_site:
  readmem(rdr_health_saved,5)

rdr_melee_guard_site:
  readmem(rdr_melee_guard_saved,6)

rdr_ranged_guard_site:
  readmem(rdr_ranged_guard_saved,7)

unregistersymbol(rdr_god_mode)
unregistersymbol(rdr_infinite_health)
unregistersymbol(rdr_player_stats)
unregistersymbol(rdr_health_saved)
unregistersymbol(rdr_health_site)
unregistersymbol(rdr_melee_guard_saved)
unregistersymbol(rdr_melee_guard_site)
unregistersymbol(rdr_ranged_guard_saved)
unregistersymbol(rdr_ranged_guard_site)
dealloc(rdr_health_mem)
dealloc(rdr_melee_guard_mem)
dealloc(rdr_ranged_guard_mem)
