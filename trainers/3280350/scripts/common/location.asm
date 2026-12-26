[ENABLE]
aobscanmodule(ds2_waypoint_site,DS2.exe,C4 C1 78 10 4C 24 10 ?? C1 ?? 5C ?? ?? ?? 00 00 ?? F0 59 ?? ?? D8)
assert(ds2_waypoint_site,C4 C1 78 10 4C 24 10)
alloc(ds2_waypoint_mem,0x1000,ds2_waypoint_site)
label(ds2_waypoint_return)
label(ds2_waypoint_saved)
label(ds2_waypoint_x)
label(ds2_waypoint_y)
label(ds2_waypoint_z)
label(ds2_save_location)
label(ds2_load_location)
label(ds2_go_to_waypoint)
aobscanmodule(ds2_position_site,DS2.exe,C4 C1 78 10 3E C4 C1 7B 10 76 10 ?? 8D ?? ?? ?? 00 00 ?? ?? ?? ?? 89 ?? 24)
assert(ds2_position_site,C4 C1 78 10 3E)
alloc(ds2_position_mem,0x1000,ds2_position_site)
label(ds2_save_location_skip)
label(ds2_load_location_skip)
label(ds2_position_code)
label(ds2_position_return)
label(ds2_position_saved)
label(ds2_waypoint_height)
label(ds2_saved_x)
label(ds2_saved_y)
label(ds2_saved_z)
label(ds2_location_saved)

ds2_waypoint_mem:
  movss xmm1,dword ptr [r12+0x10]
  movss dword ptr [ds2_waypoint_x],xmm1
  movss xmm1,dword ptr [r12+0x14]
  movss dword ptr [ds2_waypoint_y],xmm1
  movss xmm1,dword ptr [r12+0x18]
  movss dword ptr [ds2_waypoint_z],xmm1
  readmem(ds2_waypoint_site,7)
  jmp ds2_waypoint_return

ds2_waypoint_saved:
  readmem(ds2_waypoint_site,7)

align 0x10
ds2_waypoint_x:
  dd 0

ds2_waypoint_y:
  dd 0

ds2_waypoint_z:
  dd 0

ds2_save_location:
  dd 0

ds2_load_location:
  dd 0

ds2_go_to_waypoint:
  dd 0


ds2_position_mem:
  push rax
  cmp dword ptr [ds2_save_location],1
  jne ds2_save_location_skip
  mov dword ptr [ds2_save_location],0
  mov rax,[r14]
  mov [ds2_saved_x],rax
  mov rax,[r14+8]
  mov [ds2_saved_y],rax
  mov rax,[r14+0x10]
  mov [ds2_saved_z],rax
  mov dword ptr [ds2_location_saved],1

ds2_save_location_skip:
  cmp dword ptr [ds2_load_location],1
  jne ds2_load_location_skip
  mov dword ptr [ds2_load_location],0
  cmp dword ptr [ds2_location_saved],1
  jne ds2_load_location_skip
  mov rax,[ds2_saved_x]
  mov [r14],rax
  mov rax,[ds2_saved_y]
  mov [r14+8],rax
  mov rax,[ds2_saved_z]
  mov [r14+0x10],rax

ds2_load_location_skip:
  cmp dword ptr [ds2_go_to_waypoint],1
  jne ds2_position_code
  mov dword ptr [ds2_go_to_waypoint],0
  mov eax,[ds2_waypoint_x]
  or eax,[ds2_waypoint_y]
  or eax,[ds2_waypoint_z]
  test eax,eax
  je ds2_position_code
  cvtss2sd xmm7,dword ptr [ds2_waypoint_x]
  movsd qword ptr [r14],xmm7
  cvtss2sd xmm7,dword ptr [ds2_waypoint_y]
  movsd qword ptr [r14+8],xmm7
  cvtss2sd xmm7,dword ptr [ds2_waypoint_z]
  addsd xmm7,qword ptr [ds2_waypoint_height]
  movsd qword ptr [r14+0x10],xmm7

ds2_position_code:
  pop rax
  readmem(ds2_position_site,5)
  jmp ds2_position_return

ds2_position_saved:
  readmem(ds2_position_site,5)

align 0x10
ds2_waypoint_height:
  dq 0x4014000000000000

ds2_saved_x:
  dq 0

ds2_saved_y:
  dq 0

ds2_saved_z:
  dq 0

ds2_location_saved:
  dd 0

ds2_waypoint_site:
  jmp ds2_waypoint_mem
  nop 0x2
ds2_waypoint_return:

ds2_position_site:
  jmp ds2_position_mem
ds2_position_return:

registersymbol(ds2_waypoint_site)
registersymbol(ds2_waypoint_saved)
registersymbol(ds2_save_location)
registersymbol(ds2_load_location)
registersymbol(ds2_go_to_waypoint)
registersymbol(ds2_position_site)
registersymbol(ds2_position_saved)

[DISABLE]
ds2_waypoint_site:
  readmem(ds2_waypoint_saved,7)

ds2_position_site:
  readmem(ds2_position_saved,5)

unregistersymbol(ds2_go_to_waypoint)
unregistersymbol(ds2_load_location)
unregistersymbol(ds2_save_location)
unregistersymbol(ds2_waypoint_saved)
unregistersymbol(ds2_waypoint_site)
unregistersymbol(ds2_position_saved)
unregistersymbol(ds2_position_site)
dealloc(ds2_waypoint_mem)
dealloc(ds2_position_mem)
