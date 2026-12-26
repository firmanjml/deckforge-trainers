[ENABLE]
aobscanmodule(sr_vehicle_damage_site,SaintsRow_DX12.exe,0F 57 C0 0F 2E C8 74 ?? F3 0F 58 49 ?? ?? 8B ?? ?? ?? 00 00)
assert(sr_vehicle_damage_site,0F 57 C0 0F 2E C8)
alloc(sr_vehicle_damage_mem,0x1000,sr_vehicle_damage_site)
label(sr_vehicle_damage_at_3c)
label(sr_vehicle_damage_at_51)
label(sr_vehicle_damage_at_67)
label(sr_vehicle_damage_return)
label(sr_vehicle_health)
label(sr_one_hit_vehicles)
label(sr_vehicle_multiplier)

sr_vehicle_damage_mem:
  push rax
  cvtss2si eax,xmm1
  cmp eax,-1
  jge sr_vehicle_damage_at_67
  mov rax,qword ptr [sr_vehicle]
  cmp rax,rcx
  jne sr_vehicle_damage_at_3c
  cmp dword ptr [sr_vehicle_health],1
  jne sr_vehicle_damage_at_67
  mov eax,0x98967f
  cvtsi2ss xmm1,eax
  jmp sr_vehicle_damage_at_67

sr_vehicle_damage_at_3c:
  cmp dword ptr [sr_vehicle_multiplier],0
  je sr_vehicle_damage_at_51
  mulss xmm1,dword ptr [sr_vehicle_multiplier]

sr_vehicle_damage_at_51:
  cmp dword ptr [sr_one_hit_vehicles],1
  jne sr_vehicle_damage_at_67
  mov eax,0xff676981
  cvtsi2ss xmm1,eax

sr_vehicle_damage_at_67:
  pop rax
  xorps xmm0,xmm0
  ucomiss xmm1,xmm0
  jmp sr_vehicle_damage_return

align 0x10
sr_vehicle_health:
  dd 0

sr_one_hit_vehicles:
  dd 0

sr_vehicle_multiplier:
  dd 0

sr_vehicle_damage_site:
  jmp sr_vehicle_damage_mem
  nop 0x1
sr_vehicle_damage_return:

registersymbol(sr_vehicle_damage_site)
registersymbol(sr_vehicle_health)
registersymbol(sr_one_hit_vehicles)
registersymbol(sr_vehicle_multiplier)

[DISABLE]
sr_vehicle_damage_site:
  db 0F 57 C0 0F 2E C8

unregistersymbol(sr_vehicle_multiplier)
unregistersymbol(sr_one_hit_vehicles)
unregistersymbol(sr_vehicle_health)
unregistersymbol(sr_vehicle_damage_site)
dealloc(sr_vehicle_damage_mem)
