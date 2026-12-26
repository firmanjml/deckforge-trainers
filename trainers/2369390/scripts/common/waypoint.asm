[ENABLE]
aobscanmodule(fc6_waypoint_site,FC_m64d3d12.dll,F3 0F 5C 57 FC F3 0F 5C ?? 0F 28 ?? F3 0F 5C)
assert(fc6_waypoint_site,F3 0F 5C 57 FC)
alloc(fc6_waypoint_mem,0x1000,fc6_waypoint_site)
label(fc6_waypoint_return)

fc6_waypoint_mem:
  push rax
  push rdx
  mov rdx,fc6_waypoint_x
  mov rax,qword ptr [rdi-8]
  mov qword ptr [rdx],rax
  mov eax,dword ptr [rdi]
  mov dword ptr [fc6_waypoint_z],eax
  pop rdx
  pop rax
  subss xmm2,dword ptr [rdi-4]
  jmp fc6_waypoint_return

fc6_waypoint_site:
  jmp fc6_waypoint_mem
fc6_waypoint_return:

registersymbol(fc6_waypoint_site)

[DISABLE]
fc6_waypoint_site:
  db F3 0F 5C 57 FC

unregistersymbol(fc6_waypoint_site)
dealloc(fc6_waypoint_mem)
