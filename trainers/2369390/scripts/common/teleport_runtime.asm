[ENABLE]
aobscanmodule(fc6_teleport_runtime_site,FC_m64d3d12.dll,8B 90 98 00 00 00 89 ?? ?? ?? 00 00 0F 11)
assert(fc6_teleport_runtime_site,8B 90 98 00 00 00)
alloc(fc6_teleport_runtime_mem,0x1000,fc6_teleport_runtime_site)
label(fc6_teleport_runtime_at_9c)
label(fc6_teleport_runtime_at_a4)
label(fc6_teleport_runtime_return)
label(fc6_teleport)
label(fc6_saved_xmm0)
label(fc6_player_position)
label(fc6_waypoint_x)
label(fc6_waypoint_y)
label(fc6_waypoint_z)
label(fc6_teleport_delay)

fc6_teleport_runtime_mem:
  cmp dword ptr [fc6_teleport],1
  jne fc6_teleport_runtime_at_a4
  inc dword ptr [fc6_teleport_delay]
  cmp dword ptr [fc6_teleport_delay],0x1e
  jb fc6_teleport_runtime_at_a4
  mov rdx,qword ptr [rax+0x90]
  test rdx,rdx
  je fc6_teleport_runtime_at_a4
  mov rdx,qword ptr [rdx+0x30]
  mov qword ptr [fc6_player_position],rdx
  test rdx,rdx
  je fc6_teleport_runtime_at_a4
  push rbx
  movups [fc6_saved_xmm0],xmm0
  lea rbx,[fc6_waypoint_x]
  cmp qword ptr [rbx],0
  je fc6_teleport_runtime_at_9c
  movss xmm0,dword ptr [rbx]
  movss dword ptr [rdx+0x30],xmm0
  movss xmm0,dword ptr [fc6_waypoint_y]
  movss dword ptr [rdx+0x34],xmm0
  movss xmm0,dword ptr [fc6_waypoint_z]
  push 0x40200000
  addss xmm0,dword ptr [rsp]
  add rsp,8
  movss dword ptr [rdx+0x38],xmm0
  mov dword ptr [fc6_teleport],0
  mov dword ptr [fc6_teleport_delay],0

fc6_teleport_runtime_at_9c:
  movups xmm0,[fc6_saved_xmm0]
  pop rbx

fc6_teleport_runtime_at_a4:
  mov edx,dword ptr [rax+0x98]
  jmp fc6_teleport_runtime_return

align 0x10
fc6_teleport:
  dd 0

fc6_saved_xmm0:
  dq 0
  dq 0

fc6_player_position:
  dq 0

fc6_waypoint_x:
  dd 0

fc6_waypoint_y:
  dd 0

fc6_waypoint_z:
  dq 0

fc6_teleport_delay:
  dq 0

fc6_teleport_runtime_site:
  jmp fc6_teleport_runtime_mem
  nop 0x1
fc6_teleport_runtime_return:

registersymbol(fc6_teleport_runtime_site)
registersymbol(fc6_teleport)
registersymbol(fc6_saved_xmm0)
registersymbol(fc6_player_position)
registersymbol(fc6_waypoint_x)
registersymbol(fc6_waypoint_y)
registersymbol(fc6_waypoint_z)
registersymbol(fc6_teleport_delay)

[DISABLE]
fc6_teleport_runtime_site:
  db 8B 90 98 00 00 00

unregistersymbol(fc6_teleport_delay)
unregistersymbol(fc6_waypoint_z)
unregistersymbol(fc6_waypoint_y)
unregistersymbol(fc6_waypoint_x)
unregistersymbol(fc6_player_position)
unregistersymbol(fc6_saved_xmm0)
unregistersymbol(fc6_teleport)
unregistersymbol(fc6_teleport_runtime_site)
dealloc(fc6_teleport_runtime_mem)
