[ENABLE]
aobscanmodule(bl2_fire_interval_site,Borderlands2.exe,2B 86 28 0A 00 00 39 86 D4 09 00 00 74 10)
assert(bl2_fire_interval_site,2B 86 28 0A 00 00)
alloc(bl2_fire_interval_mem,0x1000,bl2_fire_interval_site)
label(bl2_rapid_fire_skip)
label(bl2_rapid_fire_done)
label(bl2_fire_interval_return)
label(bl2_rapid_fire)
label(bl2_rapid_fire_used)

bl2_fire_interval_mem:
  cmp dword ptr [bl2_rapid_fire],1
  jne bl2_rapid_fire_skip
  mov dword ptr [bl2_rapid_fire_used],1
  mov dword ptr [esi+0x8c4],0x3ccccccd
  jmp bl2_rapid_fire_done

bl2_rapid_fire_skip:
  cmp dword ptr [bl2_rapid_fire_used],1
  jne bl2_rapid_fire_done
  mov dword ptr [esi+0x8c4],0x3dcccccd

bl2_rapid_fire_done:
  sub eax,dword ptr [esi+0xa28]
  jmp bl2_fire_interval_return

align 0x10
bl2_rapid_fire:
  dd 0

bl2_rapid_fire_used:
  dd 0

bl2_fire_interval_site:
  jmp bl2_fire_interval_mem
  nop 0x1
bl2_fire_interval_return:

registersymbol(bl2_fire_interval_site)
registersymbol(bl2_rapid_fire)
registersymbol(bl2_rapid_fire_used)

[DISABLE]
bl2_fire_interval_site:
  db 2B 86 28 0A 00 00

unregistersymbol(bl2_rapid_fire_used)
unregistersymbol(bl2_rapid_fire)
unregistersymbol(bl2_fire_interval_site)
dealloc(bl2_fire_interval_mem)
