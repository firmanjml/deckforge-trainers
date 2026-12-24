[ENABLE]
aobscanmodule(acm_waypoint_site,ACMirage.exe,48 8B 97 50 16 00 00 48 85 ?? 74 ?? 48 8D ?? ?? ?? E8 ?? ?? ?? ?? 0F 28 74 24 30 0F 5C)
assert(acm_waypoint_site,48 8B 97 50 16 00 00)
aobscanmodule(acm_waypoint_layout,ACMirage.exe,41 0F 5C ?? 50 0F 5F ?? 0F C2 ?? 02 0F 50 ?? 83 ?? 0F 75 ?? 40 ?? ?? EB ?? 40)
alloc(acm_waypoint_mem,0x1000,acm_waypoint_site)
label(acm_waypoint_return)
label(acm_waypoint_done)
label(acm_waypoint_trigger)
label(acm_player_location)
label(acm_waypoint_height)
acm_waypoint_mem:
  db 48 8B 97 50 16 00 00
  pushfq
  test rdx,rdx
  je acm_waypoint_done
  cmp dword ptr [acm_waypoint_trigger],1
  jne acm_waypoint_done
  mov dword ptr [acm_waypoint_trigger],0
  push rax
  push rbx
  sub rsp,0x10
  movups [rsp],xmm0
  lea rbx,[rdx+0x50]
  lea rax,[rsp+0x58]
  mov [acm_player_location],rbx
  movss xmm0,[rax]
  movss [rbx],xmm0
  movss xmm0,[rax+04]
  movss [rbx+04],xmm0
  movss xmm0,[rax+08]
  addss xmm0,[acm_waypoint_height]
  movss [rbx+08],xmm0
  movups xmm0,[rsp]
  add rsp,0x10
  pop rbx
  pop rax
acm_waypoint_done:
  popfq
  jmp acm_waypoint_return
align 0x10
acm_waypoint_trigger:
  dd 0
acm_waypoint_height:
  dd (float)25.0
align 8
acm_player_location:
  dq 0
acm_waypoint_site:
  jmp acm_waypoint_mem
  nop 2
acm_waypoint_return:
registersymbol(acm_waypoint_site)
registersymbol(acm_waypoint_trigger)
registersymbol(acm_player_location)

[DISABLE]
acm_waypoint_site:
  db 48 8B 97 50 16 00 00
unregistersymbol(acm_waypoint_site)
unregistersymbol(acm_waypoint_trigger)
unregistersymbol(acm_player_location)
dealloc(acm_waypoint_mem)
