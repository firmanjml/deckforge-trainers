[ENABLE]
aobscanmodule(dlb_teleport_runtime_site,engine_x64_rwdi.dll,89 81 ?? ?? 00 00 48 8B ?? ?? ?? 00 00 ?? 0F 29 ?? 24 ?? ?? 0F 29 ?? 24)
assert(dlb_teleport_runtime_site,89 81 ?? ?? 00 00)
alloc(dlb_teleport_runtime_mem,4096,dlb_teleport_runtime_site)
label(dlb_teleport_runtime_return)
label(dlb_teleport_runtime_saved)
label(dlb_teleport_runtime_teleport_check)
label(dlb_teleport_runtime_waypoint_check)
label(dlb_teleport_runtime_apply)
label(dlb_teleport_runtime_done)
label(dlb_save_location)
label(dlb_teleport)
label(dlb_teleport_waypoint)
label(dlb_teleport_counter)
label(dlb_teleport_height)
label(dlb_teleport_target)
label(dlb_player_location)
label(dlb_saved_location)
label(dlb_waypoint_location)

dlb_teleport_runtime_mem:
pushfq
  push rbx
  push rdx
  mov edx,[dlb_teleport_runtime_saved+2]
  lea rdx,[rcx+rdx]
  mov [rdx],eax
  sub rdx,8
  mov [dlb_player_location],rdx
  cmp dword ptr [dlb_save_location],1
  jne dlb_teleport_runtime_teleport_check
  mov dword ptr [dlb_save_location],0
  mov rbx,dlb_saved_location
  fld dword ptr [rdx]
  fstp dword ptr [rbx]
  fld dword ptr [rdx+4]
  fstp dword ptr [rbx+4]
  fld dword ptr [rdx+8]
  fstp dword ptr [rbx+8]
dlb_teleport_runtime_teleport_check:
  cmp dword ptr [dlb_teleport],1
  jne dlb_teleport_runtime_waypoint_check
  mov dword ptr [dlb_teleport],0
  mov rbx,dlb_saved_location
  mov [dlb_teleport_target],rbx
  mov dword ptr [dlb_teleport_counter],#250
  mov dword ptr [dlb_teleport_height],0x3F800000
  jmp dlb_teleport_runtime_apply
dlb_teleport_runtime_waypoint_check:
  cmp dword ptr [dlb_teleport_waypoint],1
  jne dlb_teleport_runtime_apply
  mov dword ptr [dlb_teleport_waypoint],0
  mov rbx,dlb_waypoint_location
  mov [dlb_teleport_target],rbx
  mov dword ptr [dlb_teleport_counter],#250
  mov dword ptr [dlb_teleport_height],0x42960000
dlb_teleport_runtime_apply:
  cmp dword ptr [dlb_teleport_counter],0
  jle dlb_teleport_runtime_done
  dec dword ptr [dlb_teleport_counter]
  mov rbx,[dlb_teleport_target]
  test rbx,rbx
  je dlb_teleport_runtime_done
  cmp dword ptr [rbx],0
  je dlb_teleport_runtime_done
  fld dword ptr [rbx]
  fstp dword ptr [rdx]
  fld dword ptr [rbx+4]
  fadd dword ptr [dlb_teleport_height]
  fstp dword ptr [rdx+4]
  fld dword ptr [rbx+8]
  fstp dword ptr [rdx+8]
dlb_teleport_runtime_done:
  pop rdx
  pop rbx
  popfq
  jmp dlb_teleport_runtime_return

dlb_teleport_runtime_saved:
  readmem(dlb_teleport_runtime_site,6)

align 8
dlb_save_location:
  dd 0
dlb_teleport:
  dd 0
dlb_teleport_waypoint:
  dd 0
dlb_teleport_counter:
  dd 0
dlb_teleport_height:
  dd (float)10.0
align 8
dlb_teleport_target:
  dq 0
dlb_player_location:
  dq 0
dlb_saved_location:
  dd 0 0 0 0
dlb_waypoint_location:
  dd 0 0 0 0

dlb_teleport_runtime_site:
  jmp dlb_teleport_runtime_mem
  nop 1
dlb_teleport_runtime_return:
registersymbol(dlb_teleport_runtime_site)
registersymbol(dlb_teleport_runtime_saved)
registersymbol(dlb_save_location)
registersymbol(dlb_teleport)
registersymbol(dlb_teleport_waypoint)
registersymbol(dlb_saved_location)
registersymbol(dlb_waypoint_location)
registersymbol(dlb_player_location)

[DISABLE]
dlb_teleport_runtime_site:
  readmem(dlb_teleport_runtime_saved,6)
unregistersymbol(dlb_player_location)
unregistersymbol(dlb_waypoint_location)
unregistersymbol(dlb_saved_location)
unregistersymbol(dlb_teleport_waypoint)
unregistersymbol(dlb_teleport)
unregistersymbol(dlb_save_location)
unregistersymbol(dlb_teleport_runtime_saved)
unregistersymbol(dlb_teleport_runtime_site)
dealloc(dlb_teleport_runtime_mem)
