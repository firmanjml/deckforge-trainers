[ENABLE]
aobscanmodule(bl3_player_location_site,Borderlands3.exe,0F 10 88 ?? ?? 00 00 8B ?? ?? ?? 00 00 0F 28 C1 0F C6 C1)
assert(bl3_player_location_site,0F 10 88 ?? ?? 00 00)
alloc(bl3_player_location_mem,0x1000,bl3_player_location_site)
label(bl3_teleport_skip)
label(bl3_teleport_done)
label(bl3_player_location_return)
label(bl3_player_location_saved)
label(bl3_teleport)
label(bl3_player_position)

bl3_player_location_mem:
  push rbx
  db 48 8D 98 // lea rbx, [rax] <s1>
  readmem(bl3_player_location_site+0x3,2)
  db 00 00
  mov qword ptr [bl3_player_position],rbx
  movups xmm1,[rbx]
  pushfq
  cmp dword ptr [bl3_teleport],1
  jne bl3_teleport_done
  mov dword ptr [bl3_teleport],0
  push rcx
  push rdx
  mov rcx,qword ptr [bl3_waypoint_position]
  test rcx,rcx
  je bl3_teleport_skip
  mov edx,dword ptr [rcx]
  test edx,edx
  je bl3_teleport_skip
  mov dword ptr [rbx],edx
  mov edx,dword ptr [rcx+4]
  mov dword ptr [rbx+4],edx
  mov edx,dword ptr [rcx+8]
  mov dword ptr [rbx+8],edx
  movups xmm1,[rbx]

bl3_teleport_skip:
  pop rdx
  pop rcx

bl3_teleport_done:
  popfq
  pop rbx
  jmp bl3_player_location_return

bl3_player_location_saved:
  readmem(bl3_player_location_site,7)

align 0x10
bl3_teleport:
  dd 0

bl3_player_position:
  dq 0

bl3_player_location_site:
  jmp bl3_player_location_mem
  nop 0x2
bl3_player_location_return:

registersymbol(bl3_player_location_site)
registersymbol(bl3_player_location_saved)
registersymbol(bl3_teleport)
registersymbol(bl3_player_position)

[DISABLE]
bl3_player_location_site:
  readmem(bl3_player_location_saved,7)

unregistersymbol(bl3_player_position)
unregistersymbol(bl3_teleport)
unregistersymbol(bl3_player_location_saved)
unregistersymbol(bl3_player_location_site)
dealloc(bl3_player_location_mem)
