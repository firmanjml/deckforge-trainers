[ENABLE]
aobscanmodule(bl2_vitals_site,Borderlands2.exe,F3 0F 10 40 6C F3 0F 11 45 08 D9 45 08 ?? ?? 5D C2 04 00 CC CC)
assert(bl2_vitals_site,F3 0F 10 40 6C F3 0F 11 45 08)
alloc(bl2_vitals_mem,0x1000,bl2_vitals_site)
label(bl2_infinite_health_at_34)
label(bl2_infinite_health_end)
label(bl2_infinite_health_skip)
label(bl2_one_hit_kill_end)
label(bl2_one_hit_kill_skip)
label(bl2_vitals_return)
label(bl2_infinite_health)
label(bl2_one_hit_kill)

bl2_vitals_mem:
  cmp dword ptr [bl2_infinite_health],1
  jne bl2_infinite_health_skip
  cmp dword ptr [eax+0x3c],0x1ba31518
  je bl2_infinite_health_at_34
  cmp dword ptr [eax+0x40],0
  je bl2_infinite_health_end
  cmp dword ptr [eax+0x64],0
  je bl2_infinite_health_end
  cmp dword ptr [eax+0x68],0
  je bl2_infinite_health_end

bl2_infinite_health_at_34:
  push ebx
  mov ebx,dword ptr [eax+0x58]
  mov dword ptr [eax+0x6c],ebx
  pop ebx

bl2_infinite_health_end:

bl2_infinite_health_skip:
  movss xmm0,dword ptr [eax+0x6c]
  cmp dword ptr [bl2_one_hit_kill],1
  jne bl2_one_hit_kill_skip
  cmp dword ptr [eax+0x3c],0x1ba31518
  je bl2_one_hit_kill_end
  cmp dword ptr [eax+0x40],0
  jne bl2_one_hit_kill_end
  cmp dword ptr [eax+0x64],0
  jne bl2_one_hit_kill_end
  cmp dword ptr [eax+0x68],0
  jne bl2_one_hit_kill_end
  cmp dword ptr [eax+0x6c],0x3fc00000
  jle bl2_one_hit_kill_end
  mov dword ptr [eax+0x6c],0x3f800000

bl2_one_hit_kill_end:

bl2_one_hit_kill_skip:
  movss dword ptr [ebp+8],xmm0
  jmp bl2_vitals_return

align 0x10
bl2_infinite_health:
  dd 0

bl2_one_hit_kill:
  dd 0

bl2_vitals_site:
  jmp bl2_vitals_mem
  nop 0x5
bl2_vitals_return:

registersymbol(bl2_vitals_site)
registersymbol(bl2_infinite_health)
registersymbol(bl2_one_hit_kill)

[DISABLE]
bl2_vitals_site:
  db F3 0F 10 40 6C F3 0F 11 45 08

unregistersymbol(bl2_one_hit_kill)
unregistersymbol(bl2_infinite_health)
unregistersymbol(bl2_vitals_site)
dealloc(bl2_vitals_mem)
