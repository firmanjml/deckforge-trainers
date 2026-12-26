[ENABLE]
aobscanmodule(dl2_teleport_runtime_site,engine_x64_rwdi.dll,89 81 ?? ?? 00 00 48 8B ?? ?? ?? 00 00 E8 ?? ?? ?? ?? 48 8B ?? ?? ?? 00 00 48 8D ?? 24)
assert(dl2_teleport_runtime_site,89 81 ?? ?? 00 00)
alloc(dl2_teleport_runtime_mem,4096,dl2_teleport_runtime_site)
label(dl2_teleport_runtime_teleport)
label(dl2_teleport_runtime_teleport_flag)
label(dl2_teleport_runtime_waypoint)
label(dl2_teleport_runtime_waypoint_flag)
label(dl2_teleport_runtime_apply)
label(dl2_teleport_runtime_done)
label(dl2_teleport_runtime_save)
label(dl2_teleport_runtime_counter)
label(dl2_teleport_runtime_current)
label(dl2_teleport_runtime_player_location)
label(dl2_teleport_runtime_saved_location)
label(dl2_teleport_runtime_waypoint_location)
label(dl2_teleport_runtime_height)
label(dl2_teleport_runtime_saved)
label(dl2_teleport_runtime_return)

dl2_teleport_runtime_mem:
pushfq
  push rbx
  push rdx
  mov edx,[dl2_teleport_runtime_saved+2]
  lea rdx,[rcx+rdx]
  mov [rdx],eax
  lea rdx,[rdx-8]
  mov [dl2_teleport_runtime_player_location],rdx
  cmp dword ptr [dl2_teleport_runtime_save],1
  jne dl2_teleport_runtime_teleport
  mov dword ptr [dl2_teleport_runtime_save],0
  mov rbx,dl2_teleport_runtime_saved_location
  fld dword ptr [rdx]
  fstp dword ptr [rbx]
  fld dword ptr [rdx+4]
  fstp dword ptr [rbx+4]
  fld dword ptr [rdx+8]
  fstp dword ptr [rbx+8]
dl2_teleport_runtime_teleport:
  cmp dword ptr [dl2_teleport_runtime_teleport_flag],1
  jne dl2_teleport_runtime_waypoint
  mov dword ptr [dl2_teleport_runtime_teleport_flag],0
  mov rbx,dl2_teleport_runtime_saved_location
  mov [dl2_teleport_runtime_current],rbx
  mov dword ptr [dl2_teleport_runtime_counter],#1000
  jmp dl2_teleport_runtime_apply
dl2_teleport_runtime_waypoint:
  cmp dword ptr [dl2_teleport_runtime_waypoint_flag],1
  jne dl2_teleport_runtime_apply
  mov dword ptr [dl2_teleport_runtime_waypoint_flag],0
  mov rbx,dl2_teleport_runtime_waypoint_location
  mov [dl2_teleport_runtime_current],rbx
  mov dword ptr [dl2_teleport_runtime_counter],#1000
dl2_teleport_runtime_apply:
  cmp dword ptr [dl2_teleport_runtime_counter],0
  jle dl2_teleport_runtime_done
  dec dword ptr [dl2_teleport_runtime_counter]
  mov rbx,[dl2_teleport_runtime_current]
  test rbx,rbx
  je dl2_teleport_runtime_done
  cmp dword ptr [rbx],0
  je dl2_teleport_runtime_done
  fld dword ptr [rbx]
  fstp dword ptr [rdx]
  fld dword ptr [rbx+8]
  fstp dword ptr [rdx+8]
  fld dword ptr [rbx+4]
  fadd dword ptr [dl2_teleport_runtime_height]
  fstp dword ptr [rdx+4]
dl2_teleport_runtime_done:
  pop rdx
  pop rbx
  popfq
  jmp dl2_teleport_runtime_return

align 8
dl2_teleport_runtime_save:
  dd 0
dl2_teleport_runtime_teleport_flag:
  dd 0
dl2_teleport_runtime_waypoint_flag:
  dd 0
dl2_teleport_runtime_counter:
  dd 0
dl2_teleport_runtime_current:
  dq 0
dl2_teleport_runtime_player_location:
  dq 0
dl2_teleport_runtime_saved_location:
  dd 0
  dd 0
  dd 0
  dd 0
dl2_teleport_runtime_waypoint_location:
  dd 0
  dd 0
  dd 0
  dd 0
dl2_teleport_runtime_height:
  dd (float)50.0
dl2_teleport_runtime_saved:
  readmem(dl2_teleport_runtime_site,6)

dl2_teleport_runtime_site:
  jmp dl2_teleport_runtime_mem
  nop 1
dl2_teleport_runtime_return:

registersymbol(dl2_teleport_runtime_site)
registersymbol(dl2_teleport_runtime_saved)
registersymbol(dl2_teleport_runtime_save)
registersymbol(dl2_teleport_runtime_teleport_flag)
registersymbol(dl2_teleport_runtime_waypoint_flag)
registersymbol(dl2_teleport_runtime_waypoint_location)

[DISABLE]
dl2_teleport_runtime_site:
  readmem(dl2_teleport_runtime_saved,6)
unregistersymbol(dl2_teleport_runtime_waypoint_location)
unregistersymbol(dl2_teleport_runtime_waypoint_flag)
unregistersymbol(dl2_teleport_runtime_teleport_flag)
unregistersymbol(dl2_teleport_runtime_save)
unregistersymbol(dl2_teleport_runtime_saved)
unregistersymbol(dl2_teleport_runtime_site)
dealloc(dl2_teleport_runtime_mem)
