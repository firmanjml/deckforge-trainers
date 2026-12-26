[ENABLE]
aobscanmodule(cd_location_scan,CrimsonDesert.exe,8B ?? 04 89 83 F0 00 00 00 ?? 8B ?? ?? ?? 00 00 ?? 63)
aobscanregion(cd_location_site,cd_location_scan+0x3,cd_location_scan+0x8,89 83 F0 00 00 00)
assert(cd_location_site,89 83 F0 00 00 00)
alloc(cd_location_mem,0x1000,cd_location_site)
label(cd_location_teleport)
label(cd_location_marker)
label(cd_location_code)
label(cd_location_return)
label(cd_location_saved)
label(cd_saved_height)
label(cd_marker_height)
label(cd_world_position)
label(cd_location_slot)
label(cd_save_location)
label(cd_teleport_saved)
label(cd_teleport_marker)
label(cd_marker_location)
label(cd_saved_locations)
aobscanmodule(cd_marker_site,CrimsonDesert.exe,C5 FA 10 46 20 ?? ?? ?? 57 ?? ?? ?? ?? 2E ?? 7A ?? 75 ?? C5 FA 10 ?? 24)
assert(cd_marker_site,C5 FA 10 46 20)
alloc(cd_marker_mem,0x1000,cd_marker_site)
label(cd_marker_return)
label(cd_marker_saved)

cd_location_mem:
  pushfq
  push rax
  push rcx
  push rdx
  sub rsp,0x10
  movups [rsp],xmm0
  mov rax,[cd_world_position]
  test rax,rax
  je cd_location_code
  lea rdx,[rbx+0x90]
  mov ecx,[cd_location_slot]
  and ecx,0xF
  shl ecx,4
  push rdx
  mov rdx,cd_saved_locations
  add rcx,rdx
  pop rdx
  cmp dword ptr [cd_save_location],1
  jne cd_location_teleport
  mov dword ptr [cd_save_location],0
  movss xmm0,dword ptr [rax]
  movss dword ptr [rcx],xmm0
  movss xmm0,dword ptr [rax+4]
  movss dword ptr [rcx+4],xmm0
  movss xmm0,dword ptr [rax+8]
  movss dword ptr [rcx+8],xmm0

cd_location_teleport:
  cmp dword ptr [cd_teleport_saved],1
  jne cd_location_marker
  mov dword ptr [cd_teleport_saved],0
  cmp qword ptr [rcx],0
  je cd_location_marker
  movss xmm0,dword ptr [rcx+0x0]
  subss xmm0,dword ptr [rax+0x0]
  addss xmm0,dword ptr [rdx+0x0]
  movss dword ptr [rdx+0x0],xmm0
  movss xmm0,dword ptr [rcx+0x4]
  subss xmm0,dword ptr [rax+0x4]
  addss xmm0,dword ptr [rdx+0x4]
  addss xmm0,dword ptr [cd_saved_height]
  movss dword ptr [rdx+0x4],xmm0
  movss xmm0,dword ptr [rcx+0x8]
  subss xmm0,dword ptr [rax+0x8]
  addss xmm0,dword ptr [rdx+0x8]
  movss dword ptr [rdx+0x8],xmm0

cd_location_marker:
  cmp dword ptr [cd_teleport_marker],1
  jne cd_location_code
  mov dword ptr [cd_teleport_marker],0
  mov rcx,cd_marker_location
  cmp dword ptr [rcx],0
  je cd_location_code
  movss xmm0,dword ptr [rcx+0x0]
  subss xmm0,dword ptr [rax+0x0]
  addss xmm0,dword ptr [rdx+0x0]
  movss dword ptr [rdx+0x0],xmm0
  movss xmm0,dword ptr [rcx+0x8]
  subss xmm0,dword ptr [rax+0x8]
  addss xmm0,dword ptr [rdx+0x8]
  movss dword ptr [rdx+0x8],xmm0
  movss xmm0,dword ptr [rdx+4] // the marker has no height, so drop in from above
  addss xmm0,dword ptr [cd_marker_height]
  movss dword ptr [rdx+4],xmm0

cd_location_code:
  movups xmm0,[rsp]
  add rsp,0x10
  pop rdx
  pop rcx
  pop rax
  popfq
  readmem(cd_location_site,6)
  jmp cd_location_return

cd_location_saved:
  readmem(cd_location_site,6)

align 0x10
cd_saved_height:
  dd 0x40A00000

cd_marker_height:
  dd 0x434D0000

cd_world_position:
  dq 0

cd_location_slot:
  dd 0

cd_save_location:
  dd 0

cd_teleport_saved:
  dd 0

cd_teleport_marker:
  dd 0

cd_marker_location:
  dd 0 0 0 0

cd_saved_locations:
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0


cd_marker_mem:
  push rax
  mov rax,cd_marker_location
  movss xmm0,dword ptr [rsi+0x28]
  movss dword ptr [rax+8],xmm0
  movss xmm0,dword ptr [rsi+0x20]
  movss dword ptr [rax],xmm0
  pop rax
  readmem(cd_marker_site,5)
  jmp cd_marker_return

cd_marker_saved:
  readmem(cd_marker_site,5)

cd_location_site:
  jmp cd_location_mem
  nop 0x1
cd_location_return:

cd_marker_site:
  jmp cd_marker_mem
cd_marker_return:

registersymbol(cd_location_site)
registersymbol(cd_location_saved)
registersymbol(cd_world_position)
registersymbol(cd_location_slot)
registersymbol(cd_save_location)
registersymbol(cd_teleport_saved)
registersymbol(cd_teleport_marker)
registersymbol(cd_marker_location)
registersymbol(cd_saved_locations)
registersymbol(cd_marker_site)
registersymbol(cd_marker_saved)

[DISABLE]
cd_location_site:
  readmem(cd_location_saved,6)

cd_marker_site:
  readmem(cd_marker_saved,5)

unregistersymbol(cd_saved_locations)
unregistersymbol(cd_marker_location)
unregistersymbol(cd_teleport_marker)
unregistersymbol(cd_teleport_saved)
unregistersymbol(cd_save_location)
unregistersymbol(cd_location_slot)
unregistersymbol(cd_world_position)
unregistersymbol(cd_location_saved)
unregistersymbol(cd_location_site)
unregistersymbol(cd_marker_saved)
unregistersymbol(cd_marker_site)
dealloc(cd_location_mem)
dealloc(cd_marker_mem)
