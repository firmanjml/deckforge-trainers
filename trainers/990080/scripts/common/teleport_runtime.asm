// Requires player_pointer. Set a map waypoint, let its coordinates be captured,
// then write 1 to hl_waypoint_teleport. Source raises destination Z by 5000.

[ENABLE]
aobscanmodule(hl_tp_scan,HogwartsLegacy.exe,40 38 ?? ?? ?? 00 00 0F 85 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 74 ?? 0F 10 89 ?? ?? 00 00)
aobscanregion(hl_tp_site,hl_tp_scan+0x19,hl_tp_scan+0x1F,0F 10 89 ?? ?? 00 00)
assert(hl_tp_site,0F 10 89 ?? ?? 00 00)
aobscanmodule(hl_wp_scan,HogwartsLegacy.exe,E8 ?? ?? ?? ?? 84 C0 0F 85 ?? ?? 00 00 F3 0F 10 8B ?? ?? 00 00 F3 0F 10 ?? ?? ?? 00 00 F3 0F 5C)
aobscanregion(hl_wp_site,hl_wp_scan+0xD,hl_wp_scan+0x14,F3 0F 10 8B ?? ?? 00 00)
assert(hl_wp_site,F3 0F 10 8B ?? ?? 00 00)
alloc(hl_tp_mem,1024,hl_tp_site)
alloc(hl_wp_mem,1024,hl_wp_site)
label(hl_tp_original)
label(hl_tp_done)
label(hl_tp_return)
label(hl_waypoint_teleport)
label(hl_saved_waypoint_coordinates)
label(hl_location_base)
label(hl_tp_height)
label(hl_wp_original)
label(hl_wp_return)

hl_tp_mem:
  pushfq
  push rax
  push rbx
  push rdx
  mov edx,[hl_tp_original+3]
  lea rbx,[rcx+rdx]
  mov rdx,[rcx+0x20]
  mov rax,hl_player
  cmp [rax],rdx
  jne hl_tp_done
  mov [hl_location_base],rbx
  cmp dword ptr [hl_waypoint_teleport],1
  jne hl_tp_done
  mov dword ptr [hl_waypoint_teleport],0
  mov rdx,hl_saved_waypoint_coordinates
  cmp dword ptr [rdx],0
  je hl_tp_done
  movss xmm1,[rdx]
  movss [rbx],xmm1
  movss xmm1,[rdx+4]
  movss [rbx+4],xmm1
  movss xmm1,[rdx+8]
  addss xmm1,[hl_tp_height]
  movss [rbx+8],xmm1
hl_tp_done:
  pop rdx
  pop rbx
  pop rax
  popfq
hl_tp_original:
  readmem(hl_tp_site,7)
  jmp hl_tp_return

align 8
hl_location_base:
  dq 0
hl_saved_waypoint_coordinates:
  dd 0
  dd 0
  dd 0
  dd 0
hl_waypoint_teleport:
  dd 0
hl_tp_height:
  dd (float)5000.0

hl_wp_mem:
  push rdx
  push rax
  mov edx,[hl_wp_original+4]
  lea rdx,[rbx+rdx]
  mov rax,hl_saved_waypoint_coordinates
  movss xmm1,[rdx+8]
  movss [rax+8],xmm1
  movss xmm1,[rdx+4]
  movss [rax+4],xmm1
  movss xmm1,[rdx]
  movss [rax],xmm1
  pop rax
  pop rdx
hl_wp_original:
  readmem(hl_wp_site,8)
  jmp hl_wp_return

hl_tp_site:
  jmp hl_tp_mem
  nop 2
hl_tp_return:
hl_wp_site:
  jmp hl_wp_mem
  nop 3
hl_wp_return:

registersymbol(hl_tp_site)
registersymbol(hl_wp_site)
registersymbol(hl_tp_original)
registersymbol(hl_wp_original)
registersymbol(hl_waypoint_teleport)

[DISABLE]
hl_wp_site:
  readmem(hl_wp_original,8)
hl_tp_site:
  readmem(hl_tp_original,7)
unregistersymbol(hl_waypoint_teleport)
unregistersymbol(hl_wp_original)
unregistersymbol(hl_tp_original)
unregistersymbol(hl_wp_site)
unregistersymbol(hl_tp_site)
dealloc(hl_wp_mem)
dealloc(hl_tp_mem)
