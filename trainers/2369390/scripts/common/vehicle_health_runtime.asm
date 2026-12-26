[ENABLE]
aobscanmodule(fc6_vehicle_health_runtime_site,FC_m64d3d12.dll,F3 0F 10 B1 ?? ?? 00 00 0F 2E F1 0F 84 ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00 F3 0F 5D)
assert(fc6_vehicle_health_runtime_site,F3 0F 10 B1 ?? ?? 00 00)
alloc(fc6_vehicle_health_runtime_mem,0x1000,fc6_vehicle_health_runtime_site)
label(fc6_vehicle_health_runtime_at_3a)
label(fc6_vehicle_health_runtime_at_4a)
label(fc6_vehicle_health_runtime_at_63)
label(fc6_vehicle_health_runtime_return)
label(fc6_vehicle_health_runtime_saved)
label(fc6_vehicle_health)
label(fc6_one_hit_vehicles)

fc6_vehicle_health_runtime_mem:
  push rax
  mov rax,qword ptr [fc6_vehicle]
  cmp rax,rcx
  db 48 8D 81 // lea rax, [rcx] <s1>
  readmem(fc6_vehicle_health_runtime_site+0x4,2)
  db 00 00
  jne fc6_vehicle_health_runtime_at_4a
  cmp dword ptr [fc6_vehicle_health],1
  jne fc6_vehicle_health_runtime_at_63
  comiss xmm1,dword ptr [rax]
  movss xmm6,dword ptr [rax-4]
  jae fc6_vehicle_health_runtime_at_3a
  movss xmm1,xmm6

fc6_vehicle_health_runtime_at_3a:
  movss dword ptr [rax],xmm6
  mov dword ptr [rax+8],0x3f800000
  jmp fc6_vehicle_health_runtime_at_63

fc6_vehicle_health_runtime_at_4a:
  cmp dword ptr [fc6_one_hit_vehicles],1
  jne fc6_vehicle_health_runtime_at_63
  comiss xmm1,dword ptr [rax]
  jae fc6_vehicle_health_runtime_at_63
  xorps xmm1,xmm1

fc6_vehicle_health_runtime_at_63:
  movss xmm6,dword ptr [rax]
  pop rax
  jmp fc6_vehicle_health_runtime_return

fc6_vehicle_health_runtime_saved:
  readmem(fc6_vehicle_health_runtime_site,8)

align 0x10
fc6_vehicle_health:
  dd 0

fc6_one_hit_vehicles:
  dd 0

fc6_vehicle_health_runtime_site:
  jmp fc6_vehicle_health_runtime_mem
  nop 0x3
fc6_vehicle_health_runtime_return:

registersymbol(fc6_vehicle_health_runtime_site)
registersymbol(fc6_vehicle_health_runtime_saved)
registersymbol(fc6_vehicle_health)
registersymbol(fc6_one_hit_vehicles)

[DISABLE]
fc6_vehicle_health_runtime_site:
  readmem(fc6_vehicle_health_runtime_saved,8)

unregistersymbol(fc6_one_hit_vehicles)
unregistersymbol(fc6_vehicle_health)
unregistersymbol(fc6_vehicle_health_runtime_saved)
unregistersymbol(fc6_vehicle_health_runtime_site)
dealloc(fc6_vehicle_health_runtime_mem)
