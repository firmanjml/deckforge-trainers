[ENABLE]
aobscanmodule(bl4_player_location_hook_site,Borderlands4.exe,48 8B 81 ?? ?? 00 00 ?? ?? ?? 0F 85 ?? ?? ?? ?? F2 0F 10 ?? ?? ?? 00 00 F2 0F 5D ?? ?? ?? 00 00)
assert(bl4_player_location_hook_site,48 8B 81 ?? ?? 00 00)
alloc(bl4_player_location_hook_mem,0x1000,bl4_player_location_hook_site)
label(bl4_player_location_hook_return)
label(bl4_player_location_hook_saved)
label(bl4_player_location_hook_check_teleport)
label(bl4_player_location_hook_check_waypoint)
label(bl4_player_location_hook_teleport_done)
label(bl4_player_location_hook_location_done)
label(bl4_player_location_hook_set_player_speed)
label(bl4_player_location_hook_notplayer)
label(bl4_player_location_hook_reset_ai_speed)
label(bl4_player_location_hook_code)
label(bl4_playerspeed)
label(bl4_aispeed)
label(bl4_player_location_hook_player_speed_changed)
label(bl4_player_location_hook_ai_speed_changed)
label(bl4_save_location)
label(bl4_teleport)
label(bl4_teleport_waypoint)
label(bl4_player_location_hook_location_saved)
label(bl4_player_location_hook_waypoint_lift)
label(bl4_player_location)
label(bl4_player_location_hook_saved_x)
label(bl4_player_location_hook_saved_y)
label(bl4_player_location_hook_saved_z)

bl4_player_location_hook_mem:
  db 48 8B 81 // mov rax,[rcx+s1]
  readmem(bl4_player_location_hook_site+0x3,4)
  push rdx
  mov rdx,bl4_player
  cmp [rdx],rcx
  jne bl4_player_location_hook_notplayer
  test rax,rax
  je bl4_player_location_hook_location_done
  db 48 8D 90 // lea rdx,[rax+s2]
  readmem(bl4_player_location_hook_site+0x14,4)
  lea rdx,[rdx-0x20]
  mov [bl4_player_location],rdx
  push rax
  cmp dword ptr [bl4_save_location],0x1
  jne bl4_player_location_hook_check_teleport
  mov dword ptr [bl4_save_location],0x0
  mov rax,[rdx]
  mov [bl4_player_location_hook_saved_x],rax
  mov rax,[rdx+0x8]
  mov [bl4_player_location_hook_saved_y],rax
  mov rax,[rdx+0x10]
  mov [bl4_player_location_hook_saved_z],rax
  mov dword ptr [bl4_player_location_hook_location_saved],0x1

bl4_player_location_hook_check_teleport:
  cmp dword ptr [bl4_teleport],0x1
  jne bl4_player_location_hook_check_waypoint
  mov dword ptr [bl4_teleport],0x0
  cmp dword ptr [bl4_player_location_hook_location_saved],0x1
  jne bl4_player_location_hook_check_waypoint
  mov rax,[bl4_player_location_hook_saved_x]
  mov [rdx],rax
  mov rax,[bl4_player_location_hook_saved_y]
  mov [rdx+0x8],rax
  mov rax,[bl4_player_location_hook_saved_z]
  mov [rdx+0x10],rax

bl4_player_location_hook_check_waypoint:
  cmp dword ptr [bl4_teleport_waypoint],0x1
  jne bl4_player_location_hook_teleport_done
  mov dword ptr [bl4_teleport_waypoint],0x0
  mov rax,[bl4_waypoint_x]
  or rax,[bl4_waypoint_y]
  or rax,[bl4_waypoint_z]
  je bl4_player_location_hook_teleport_done
  mov rax,[bl4_waypoint_x]
  mov [rdx],rax
  mov rax,[bl4_waypoint_y]
  mov [rdx+0x8],rax
  fld qword ptr [bl4_waypoint_z]
  fadd dword ptr [bl4_player_location_hook_waypoint_lift]
  fstp qword ptr [rdx+0x10]

bl4_player_location_hook_teleport_done:
  pop rax

bl4_player_location_hook_location_done:
  cmp dword ptr [bl4_playerspeed],0x0
  jne bl4_player_location_hook_set_player_speed
  cmp dword ptr [bl4_player_location_hook_player_speed_changed],0x0
  je bl4_player_location_hook_code
  mov dword ptr [bl4_player_location_hook_player_speed_changed],0x0
  mov dword ptr [rcx+0x74],0x3F800000
  jmp bl4_player_location_hook_code

bl4_player_location_hook_set_player_speed:
  mov dword ptr [bl4_player_location_hook_player_speed_changed],0x1
  fld dword ptr [bl4_playerspeed]
  fstp dword ptr [rcx+0x74]
  jmp bl4_player_location_hook_code

bl4_player_location_hook_notplayer:
  cmp dword ptr [bl4_aispeed],0x0
  je bl4_player_location_hook_reset_ai_speed
  mov dword ptr [bl4_player_location_hook_ai_speed_changed],0x1
  fld dword ptr [bl4_aispeed]
  fstp dword ptr [rcx+0x74]
  jmp bl4_player_location_hook_code

bl4_player_location_hook_reset_ai_speed:
  cmp dword ptr [bl4_player_location_hook_ai_speed_changed],0x0
  je bl4_player_location_hook_code
  mov dword ptr [rcx+0x74],0x3F800000

bl4_player_location_hook_code:
  pop rdx
  jmp bl4_player_location_hook_return

align 0x10
bl4_playerspeed:
  dd 0

bl4_aispeed:
  dd 0

bl4_player_location_hook_player_speed_changed:
  dd 0

bl4_player_location_hook_ai_speed_changed:
  dd 0

bl4_save_location:
  dd 0

bl4_teleport:
  dd 0

bl4_teleport_waypoint:
  dd 0

bl4_player_location_hook_location_saved:
  dd 0

bl4_player_location_hook_waypoint_lift:
  dd (float)5000

align 0x10
bl4_player_location:
  dq 0

bl4_player_location_hook_saved_x:
  dq 0

bl4_player_location_hook_saved_y:
  dq 0

bl4_player_location_hook_saved_z:
  dq 0

bl4_player_location_hook_saved:
  readmem(bl4_player_location_hook_site,7)

bl4_player_location_hook_site:
  jmp bl4_player_location_hook_mem
  nop 0x2
bl4_player_location_hook_return:
registersymbol(bl4_player_location_hook_site)
registersymbol(bl4_player_location_hook_saved)
registersymbol(bl4_playerspeed)
registersymbol(bl4_aispeed)
registersymbol(bl4_player_location)
registersymbol(bl4_save_location)
registersymbol(bl4_teleport)
registersymbol(bl4_teleport_waypoint)

[DISABLE]
bl4_player_location_hook_site:
  readmem(bl4_player_location_hook_saved,7)
unregistersymbol(bl4_teleport_waypoint)
unregistersymbol(bl4_teleport)
unregistersymbol(bl4_save_location)
unregistersymbol(bl4_player_location)
unregistersymbol(bl4_aispeed)
unregistersymbol(bl4_playerspeed)
unregistersymbol(bl4_player_location_hook_saved)
unregistersymbol(bl4_player_location_hook_site)
dealloc(bl4_player_location_hook_mem)
