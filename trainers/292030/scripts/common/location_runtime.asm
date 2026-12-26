[ENABLE]
aobscanmodule(w3_location_hook_site,witcher3.exe,C5 FB 10 00 C5 F9 5A C0 C5 FA 11 ?? ?? C5 ?? ?? ?? C5 FA 11)
assert(w3_location_hook_site,C5 FB 10 00 C5 F9 5A C0)
alloc(w3_location_hook_mem,0x1000,w3_location_hook_site)
label(w3_location_hook_return)
label(w3_location_hook_tp_check)
label(w3_location_hook_tp_waypoint)
label(w3_location_hook_tp_apply)
label(w3_location_hook_tp_done)
label(w3_location_hook_code)
label(w3_player_location)
label(w3_location_hook_waypoint_height)
label(w3_save_location)
label(w3_teleport)
label(w3_teleport_waypoint)
label(w3_location_hook_saved_xyz)
label(w3_waypoint_x)

w3_location_hook_mem:
  mov [w3_player_location],rax
  pushfq
  push rcx
  push rdx
  cmp dword ptr [w3_save_location],0x1
  jne w3_location_hook_tp_check
  mov dword ptr [w3_save_location],0x0
  mov rcx,[rax]
  mov [w3_location_hook_saved_xyz],rcx
  mov rcx,[rax+0x8]
  mov [w3_location_hook_saved_xyz+0x8],rcx
  mov rcx,[rax+0x10]
  mov [w3_location_hook_saved_xyz+0x10],rcx

w3_location_hook_tp_check:
  cmp dword ptr [w3_teleport],0x1
  jne w3_location_hook_tp_waypoint
  mov dword ptr [w3_teleport],0x0
  lea rdx,[w3_location_hook_saved_xyz]
  cmp qword ptr [rdx],0x0
  je w3_location_hook_tp_done
  mov rcx,[rdx+0x10]
  mov [rax+0x10],rcx
  jmp w3_location_hook_tp_apply

w3_location_hook_tp_waypoint:
  cmp dword ptr [w3_teleport_waypoint],0x1
  jne w3_location_hook_tp_done
  mov dword ptr [w3_teleport_waypoint],0x0
  lea rdx,[w3_waypoint_x]
  cmp qword ptr [rdx],0x0
  je w3_location_hook_tp_done
  movsd xmm0,[rax+0x10]
  addsd xmm0,[w3_location_hook_waypoint_height]
  movsd [rax+0x10],xmm0

w3_location_hook_tp_apply:
  mov rcx,[rdx]
  mov [rax],rcx
  mov rcx,[rdx+0x8]
  mov [rax+0x8],rcx

w3_location_hook_tp_done:
  pop rdx
  pop rcx
  popfq

w3_location_hook_code:
  db C5 FB 10 00 C5 F9 5A C0
  jmp w3_location_hook_return

align 0x10
w3_player_location:
  dq 0

w3_location_hook_waypoint_height:
  dq (double)50

w3_save_location:
  dd 0

w3_teleport:
  dd 0

w3_teleport_waypoint:
  dd 0

align 0x10
w3_location_hook_saved_xyz:
  dq 0 0 0 0

w3_waypoint_x:
  dq 0 0 0 0

w3_location_hook_site:
  jmp w3_location_hook_mem
  nop 0x3
w3_location_hook_return:
registersymbol(w3_location_hook_site)
registersymbol(w3_player_location)
registersymbol(w3_save_location)
registersymbol(w3_teleport)
registersymbol(w3_teleport_waypoint)
registersymbol(w3_waypoint_x)

[DISABLE]
w3_location_hook_site:
  db C5 FB 10 00 C5 F9 5A C0
unregistersymbol(w3_waypoint_x)
unregistersymbol(w3_teleport_waypoint)
unregistersymbol(w3_teleport)
unregistersymbol(w3_save_location)
unregistersymbol(w3_player_location)
unregistersymbol(w3_location_hook_site)
dealloc(w3_location_hook_mem)
