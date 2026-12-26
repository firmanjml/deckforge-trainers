[ENABLE]
aobscanmodule(cp_movement_site,PhysX3CharacterKinematic_x64.dll,F2 0F 11 8E ?? ?? 00 00 ?? 85 ?? 0F 84 ?? ?? 00 00 F2 0F 10)
assert(cp_movement_site,F2 0F 11 8E ?? ?? 00 00)
alloc(cp_movement_mem,0x1000,cp_movement_site)
label(cp_movement_return)
label(cp_movement_saved)
label(cp_movement_code)
label(cp_movement_tp_check)
label(cp_movement_tp_go)
label(cp_movement_tp_done)
label(cp_fly_mode)
label(cp_fly_height)
label(cp_fly_speed)
label(cp_fly_north)
label(cp_fly_south)
label(cp_fly_west)
label(cp_fly_east)
label(cp_save_location)
label(cp_teleport)
label(cp_teleport_waypoint)
label(cp_movement_saved_xyz)
label(cp_waypoint_xyz)
label(cp_regional_location)
label(cp_movement_default_fly_speed)
label(cp_movement_current_height)
label(cp_movement_double_0)

cp_movement_mem:
  push rbx
  sub rsp,0x18
  movups [rsp],xmm0
  db 48 8D 9E // lea rbx,[rsi+s1]
  readmem(cp_movement_site+0x4,4)
  lea rbx,[rbx-0x10]
  mov [cp_regional_location],rbx
  cmp dword ptr [cp_fly_mode],0x1
  je @f
  movsd [cp_movement_current_height],xmm1
  jmp cp_movement_code
@@:
  cvtss2sd xmm1,[cp_fly_speed]
  comisd xmm1,[cp_movement_double_0]
  ja @f
  movsd xmm1,[cp_movement_default_fly_speed]
@@:
  cmp dword ptr [cp_fly_north],0x1
  jne @f
  movsd xmm0,[rbx+0x8]
  addsd xmm0,xmm1
  movsd [rbx+0x8],xmm0
@@:
  cmp dword ptr [cp_fly_south],0x1
  jne @f
  movsd xmm0,[rbx+0x8]
  subsd xmm0,xmm1
  movsd [rbx+0x8],xmm0
@@:
  cmp dword ptr [cp_fly_east],0x1
  jne @f
  movsd xmm0,[rbx]
  addsd xmm0,xmm1
  movsd [rbx],xmm0
@@:
  cmp dword ptr [cp_fly_west],0x1
  jne @f
  movsd xmm0,[rbx]
  subsd xmm0,xmm1
  movsd [rbx],xmm0
@@:
  cvtss2sd xmm1,[cp_fly_height]
  addsd xmm1,[cp_movement_current_height]

cp_movement_code:
  push rax
  push rcx
  mov rax,cp_player_location
  mov rax,[rax]
  test rax,rax
  je cp_movement_tp_done
  cmp dword ptr [cp_save_location],0x1
  jne cp_movement_tp_check
  mov dword ptr [cp_save_location],0x0
  mov ecx,[rax]
  mov [cp_movement_saved_xyz],ecx
  mov ecx,[rax+0x4]
  mov [cp_movement_saved_xyz+0x4],ecx
  mov ecx,[rax+0x8]
  mov [cp_movement_saved_xyz+0x8],ecx

cp_movement_tp_check:
  lea rcx,[cp_movement_saved_xyz]
  cmp dword ptr [cp_teleport],0x1
  je cp_movement_tp_go
  lea rcx,[cp_waypoint_xyz]
  cmp dword ptr [cp_teleport_waypoint],0x1
  jne cp_movement_tp_done

cp_movement_tp_go:
  mov dword ptr [cp_teleport],0x0
  mov dword ptr [cp_teleport_waypoint],0x0
  cmp dword ptr [rcx],0x0
  je cp_movement_tp_done
  movss xmm0,[rcx]
  subss xmm0,[rax]
  cvtss2sd xmm0,xmm0
  addsd xmm0,[rbx]
  movsd [rbx],xmm0
  movss xmm0,[rcx+0x4]
  subss xmm0,[rax+0x4]
  cvtss2sd xmm0,xmm0
  addsd xmm0,[rbx+0x8]
  movsd [rbx+0x8],xmm0
  movss xmm0,[rcx+0x8]
  subss xmm0,[rax+0x8]
  cvtss2sd xmm0,xmm0
  addsd xmm0,[cp_movement_default_fly_speed]
  addsd xmm1,xmm0
  addsd xmm0,[cp_movement_current_height]
  movsd [cp_movement_current_height],xmm0

cp_movement_tp_done:
  pop rcx
  pop rax
  movsd [rbx+0x10],xmm1
  movups xmm0,[rsp]
  add rsp,0x18
  pop rbx
  jmp cp_movement_return

align 0x10
cp_fly_mode:
  dd 0

cp_fly_height:
  dd 0

cp_fly_speed:
  dd 0

cp_fly_north:
  dd 0

cp_fly_south:
  dd 0

cp_fly_west:
  dd 0

cp_fly_east:
  dd 0

cp_save_location:
  dd 0

cp_teleport:
  dd 0

cp_teleport_waypoint:
  dd 0

align 0x10
cp_movement_saved_xyz:
  dd 0 0 0 0

cp_waypoint_xyz:
  dd 0 0 0 0

align 0x10
cp_regional_location:
  dq 0

align 0x10
cp_movement_default_fly_speed:
  dq (double)1

cp_movement_current_height:
  dq 0

cp_movement_double_0:
  dq 0

cp_movement_saved:
  readmem(cp_movement_site,8)

cp_movement_site:
  jmp cp_movement_mem
  nop 0x3
cp_movement_return:
registersymbol(cp_movement_site)
registersymbol(cp_movement_saved)
registersymbol(cp_fly_mode)
registersymbol(cp_fly_height)
registersymbol(cp_fly_speed)
registersymbol(cp_fly_north)
registersymbol(cp_fly_south)
registersymbol(cp_fly_west)
registersymbol(cp_fly_east)
registersymbol(cp_regional_location)
registersymbol(cp_save_location)
registersymbol(cp_teleport)
registersymbol(cp_teleport_waypoint)
registersymbol(cp_waypoint_xyz)

[DISABLE]
cp_movement_site:
  readmem(cp_movement_saved,8)
unregistersymbol(cp_waypoint_xyz)
unregistersymbol(cp_teleport_waypoint)
unregistersymbol(cp_teleport)
unregistersymbol(cp_save_location)
unregistersymbol(cp_regional_location)
unregistersymbol(cp_fly_east)
unregistersymbol(cp_fly_west)
unregistersymbol(cp_fly_south)
unregistersymbol(cp_fly_north)
unregistersymbol(cp_fly_speed)
unregistersymbol(cp_fly_height)
unregistersymbol(cp_fly_mode)
unregistersymbol(cp_movement_saved)
unregistersymbol(cp_movement_site)
dealloc(cp_movement_mem)
