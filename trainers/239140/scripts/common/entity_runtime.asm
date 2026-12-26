[ENABLE]
aobscanmodule(dl1_entity_scan,gamedll_x64_rwdi.dll,E8 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? F3 45 0F 59 6C 24 24)
aobscanregion(dl1_entity_site,dl1_entity_scan+0x1D,dl1_entity_scan+0x23,F3 45 0F 59 6C 24 24)
assert(dl1_entity_site,F3 45 0F 59 6C 24 24)
alloc(dl1_entity_mem,0x1000,dl1_entity_site)
label(dl1_entity_return)
label(dl1_entity_teleport)
label(dl1_entity_undo)
label(dl1_entity_waypoint)
label(dl1_entity_waypoint_ready)
label(dl1_entity_move)
label(dl1_entity_place)
label(dl1_entity_done)
label(dl1_player_entity)
label(dl1_save_location)
label(dl1_teleport)
label(dl1_undo_teleport)
label(dl1_teleport_waypoint)
label(dl1_saved_ready)
label(dl1_undo_ready)
label(dl1_waypoint_height)
label(dl1_saved_xyz)
label(dl1_undo_xyz)
label(dl1_waypoint_xyz)
label(dl1_target_xyz)

dl1_entity_mem:
  mov [dl1_player_entity],rcx
  pushfq
  push rax
  push rdx
  cmp dword ptr [dl1_save_location],0x1
  jne dl1_entity_teleport
  mov dword ptr [dl1_save_location],0x0
  mov rax,[rcx+0xBC]
  mov [dl1_saved_xyz],rax
  mov eax,[rcx+0xC4]
  mov [dl1_saved_xyz+0x8],eax
  mov dword ptr [dl1_saved_ready],0x1

dl1_entity_teleport:
  cmp dword ptr [dl1_teleport],0x1
  jne dl1_entity_undo
  mov dword ptr [dl1_teleport],0x0
  cmp dword ptr [dl1_saved_ready],0x1
  jne dl1_entity_done
  lea rdx,[dl1_saved_xyz]
  jmp dl1_entity_move

dl1_entity_undo:
  cmp dword ptr [dl1_undo_teleport],0x1
  jne dl1_entity_waypoint
  mov dword ptr [dl1_undo_teleport],0x0
  cmp dword ptr [dl1_undo_ready],0x1
  jne dl1_entity_done
  lea rdx,[dl1_undo_xyz]
  jmp dl1_entity_place

dl1_entity_waypoint:
  cmp dword ptr [dl1_teleport_waypoint],0x0
  je dl1_entity_done
  cmp qword ptr [dl1_waypoint_xyz],0x0
  jne dl1_entity_waypoint_ready
  // Give the waypoint component a moment to read the marker, then give up.
  inc dword ptr [dl1_teleport_waypoint]
  cmp dword ptr [dl1_teleport_waypoint],0x80
  jb dl1_entity_done
  mov dword ptr [dl1_teleport_waypoint],0x0
  jmp dl1_entity_done

dl1_entity_waypoint_ready:
  mov dword ptr [dl1_teleport_waypoint],0x0
  mov rax,[dl1_waypoint_xyz]
  mov [dl1_target_xyz],rax
  mov eax,[dl1_waypoint_xyz+0x8]
  mov [dl1_target_xyz+0x8],eax
  fld dword ptr [dl1_target_xyz+0x4]
  fadd dword ptr [dl1_waypoint_height]
  fstp dword ptr [dl1_target_xyz+0x4]
  lea rdx,[dl1_target_xyz]

dl1_entity_move:
  mov rax,[rcx+0xBC]
  mov [dl1_undo_xyz],rax
  mov eax,[rcx+0xC4]
  mov [dl1_undo_xyz+0x8],eax
  mov dword ptr [dl1_undo_ready],0x1

dl1_entity_place:
  mov rax,[rdx]
  mov [rcx+0xBC],rax
  mov eax,[rdx+0x8]
  mov [rcx+0xC4],eax

dl1_entity_done:
  pop rdx
  pop rax
  popfq
  db F3 45 0F 59 6C 24 24 // mulss xmm13,[r12+24]
  jmp dl1_entity_return

align 0x10
dl1_player_entity:
  dq 0

dl1_save_location:
  dd 0

dl1_teleport:
  dd 0

dl1_undo_teleport:
  dd 0

dl1_teleport_waypoint:
  dd 0

dl1_saved_ready:
  dd 0

dl1_undo_ready:
  dd 0

dl1_waypoint_height:
  dd (float)5

align 0x10
dl1_saved_xyz:
  dq 0 0

dl1_undo_xyz:
  dq 0 0

dl1_waypoint_xyz:
  dq 0 0

dl1_target_xyz:
  dq 0 0

dl1_entity_site:
  jmp dl1_entity_mem
  nop 0x2
dl1_entity_return:

registersymbol(dl1_entity_site)
registersymbol(dl1_player_entity)
registersymbol(dl1_save_location)
registersymbol(dl1_teleport)
registersymbol(dl1_undo_teleport)
registersymbol(dl1_teleport_waypoint)
registersymbol(dl1_waypoint_xyz)

[DISABLE]
dl1_entity_site:
  db F3 45 0F 59 6C 24 24

unregistersymbol(dl1_waypoint_xyz)
unregistersymbol(dl1_teleport_waypoint)
unregistersymbol(dl1_undo_teleport)
unregistersymbol(dl1_teleport)
unregistersymbol(dl1_save_location)
unregistersymbol(dl1_player_entity)
unregistersymbol(dl1_entity_site)
dealloc(dl1_entity_mem)
