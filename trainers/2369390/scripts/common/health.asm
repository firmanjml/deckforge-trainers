[ENABLE]
aobscanmodule(fc6_health_site,FC_m64d3d12.dll,F3 0F 11 41 18 45 84 ?? 0F 85)
assert(fc6_health_site,F3 0F 11 41 18)
alloc(fc6_health_mem,0x1000,fc6_health_site)
label(fc6_health_at_2b)
label(fc6_health_return)

fc6_health_mem:
  push rax
  mov rax,qword ptr [fc6_health_object]
  cmp rax,rcx
  jne fc6_health_at_2b
  mov eax,dword ptr [fc6_infinite_health]
  cmp eax,1
  jne fc6_health_at_2b
  movss xmm0,dword ptr [rcx+0x1c]

fc6_health_at_2b:
  pop rax
  movss dword ptr [rcx+0x18],xmm0
  jmp fc6_health_return

fc6_health_site:
  jmp fc6_health_mem
fc6_health_return:

registersymbol(fc6_health_site)

[DISABLE]
fc6_health_site:
  db F3 0F 11 41 18

unregistersymbol(fc6_health_site)
dealloc(fc6_health_mem)
