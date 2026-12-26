[ENABLE]
aobscanmodule(sht_player_scan,Townfall-Win64-Shipping.exe,48 83 EC ?? 8B 81 ?? ?? 00 00 ?? 8B ?? 89 81 ?? ?? 00 00 48 8B 89 ?? ?? 00 00)
aobscanregion(sht_player_site,sht_player_scan+0x13,sht_player_scan+0x19,48 8B 89 ?? ?? 00 00)
assert(sht_player_site,48 8B 89 ?? ?? 00 00)
alloc(sht_player_mem,0x1000,sht_player_site)
label(sht_player_location_requests)
label(sht_player_teleport)
label(sht_player_undo_teleport)
label(sht_player_speed_load)
label(sht_player_speed_apply)
label(sht_player_speed_write)
label(sht_player_code)
label(sht_player_return)
label(sht_player_saved)
label(sht_teleport_height)
label(sht_controller_slot)
label(sht_pawn_offset)
label(sht_dilation_offset)
label(sht_player_pawn)
label(sht_player_location)
label(sht_player_speed)
label(sht_ai_speed)
label(sht_save_location)
label(sht_teleport)
label(sht_undo_teleport)
label(sht_has_saved_location)
label(sht_has_previous_location)
label(sht_saved_location)
label(sht_previous_location)

sht_player_mem:
  push rax
  push rdx
  mov qword ptr [sht_player_pawn],0
  mov rax,[sht_controller_slot]
  test rax,rax
  je sht_player_code
  mov rax,[rax]
  test rax,rax
  je sht_player_code
  mov edx,[sht_pawn_offset]
  mov rax,[rax+rdx]
  mov [sht_player_pawn],rax
  test rax,rax
  je sht_player_code
  cmp rax,rcx
  je sht_player_location_requests
  mov edx,[sht_ai_speed]
  jmp sht_player_speed_apply

sht_player_location_requests:
  mov rdx,[sht_player_location]
  test rdx,rdx
  je sht_player_speed_load
  mov qword ptr [sht_player_location],0
  cmp dword ptr [sht_save_location],1
  jne sht_player_teleport
  mov dword ptr [sht_save_location],0
  mov rax,[rdx+0x0]
  mov [sht_saved_location+0x0],rax
  mov rax,[rdx+0x8]
  mov [sht_saved_location+0x8],rax
  mov rax,[rdx+0x10]
  mov [sht_saved_location+0x10],rax
  mov dword ptr [sht_has_saved_location],1

sht_player_teleport:
  cmp dword ptr [sht_teleport],1
  jne sht_player_undo_teleport
  mov dword ptr [sht_teleport],0
  cmp dword ptr [sht_has_saved_location],1
  jne sht_player_undo_teleport
  mov rax,[rdx+0x0]
  mov [sht_previous_location+0x0],rax
  mov rax,[rdx+0x8]
  mov [sht_previous_location+0x8],rax
  mov rax,[rdx+0x10]
  mov [sht_previous_location+0x10],rax
  mov dword ptr [sht_has_previous_location],1
  mov rax,[sht_saved_location+0x0]
  mov [rdx+0x0],rax
  mov rax,[sht_saved_location+0x8]
  mov [rdx+0x8],rax
  mov rax,[sht_saved_location+0x10]
  mov [rdx+0x10],rax
  fld qword ptr [rdx+0x10]
  fadd qword ptr [sht_teleport_height]
  fstp qword ptr [rdx+0x10]

sht_player_undo_teleport:
  cmp dword ptr [sht_undo_teleport],1
  jne sht_player_speed_load
  mov dword ptr [sht_undo_teleport],0
  cmp dword ptr [sht_has_previous_location],1
  jne sht_player_speed_load
  mov rax,[sht_previous_location+0x0]
  mov [rdx+0x0],rax
  mov rax,[sht_previous_location+0x8]
  mov [rdx+0x8],rax
  mov rax,[sht_previous_location+0x10]
  mov [rdx+0x10],rax
  fld qword ptr [rdx+0x10]
  fadd qword ptr [sht_teleport_height]
  fstp qword ptr [rdx+0x10]

sht_player_speed_load:
  mov edx,[sht_player_speed]

sht_player_speed_apply:
  test edx,edx
  js sht_player_code
  jne sht_player_speed_write
  mov edx,0x3F800000 // 1.0

sht_player_speed_write:
  mov eax,[sht_dilation_offset]
  test eax,eax
  je sht_player_code
  mov [rcx+rax],edx

sht_player_code:
  pop rdx
  pop rax
  readmem(sht_player_site,7)
  jmp sht_player_return

sht_player_saved:
  readmem(sht_player_site,7)

align 0x10
sht_teleport_height:
  dq (double)100

sht_controller_slot:
  dq 0

sht_pawn_offset:
  dd 0

sht_dilation_offset:
  dd 0

sht_player_pawn:
  dq 0

sht_player_location:
  dq 0

sht_player_speed:
  dd 0xFFFFFFFF

sht_ai_speed:
  dd 0xFFFFFFFF

sht_save_location:
  dd 0

sht_teleport:
  dd 0

sht_undo_teleport:
  dd 0

sht_has_saved_location:
  dd 0

sht_has_previous_location:
  dd 0

sht_saved_location:
  dq 0,0,0

sht_previous_location:
  dq 0,0,0

sht_player_site:
  jmp sht_player_mem
  nop 0x2
sht_player_return:

registersymbol(sht_player_site)
registersymbol(sht_player_saved)
registersymbol(sht_controller_slot)
registersymbol(sht_pawn_offset)
registersymbol(sht_dilation_offset)
registersymbol(sht_player_pawn)
registersymbol(sht_player_location)
registersymbol(sht_player_speed)
registersymbol(sht_ai_speed)
registersymbol(sht_save_location)
registersymbol(sht_teleport)
registersymbol(sht_undo_teleport)
registersymbol(sht_has_saved_location)
registersymbol(sht_has_previous_location)
registersymbol(sht_saved_location)
registersymbol(sht_previous_location)

[DISABLE]
// The memory stays mapped: code of other components can still read it.
sht_player_site:
  readmem(sht_player_saved,7)

unregistersymbol(sht_previous_location)
unregistersymbol(sht_saved_location)
unregistersymbol(sht_has_previous_location)
unregistersymbol(sht_has_saved_location)
unregistersymbol(sht_undo_teleport)
unregistersymbol(sht_teleport)
unregistersymbol(sht_save_location)
unregistersymbol(sht_ai_speed)
unregistersymbol(sht_player_speed)
unregistersymbol(sht_player_location)
unregistersymbol(sht_player_pawn)
unregistersymbol(sht_dilation_offset)
unregistersymbol(sht_pawn_offset)
unregistersymbol(sht_controller_slot)
unregistersymbol(sht_player_saved)
unregistersymbol(sht_player_site)
