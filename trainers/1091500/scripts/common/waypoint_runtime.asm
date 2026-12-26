[ENABLE]
aobscanmodule(cp_waypoint_site,Cyberpunk2077.exe,F3 41 0F 10 40 04 F3 0F 11 ?? ?? F3 0F 11 ?? ?? 89 ?? ?? ?? 8B ?? ?? 8B)
assert(cp_waypoint_site,F3 41 0F 10 40 04)
alloc(cp_waypoint_mem,0x1000,cp_waypoint_site)
label(cp_waypoint_return)
label(cp_waypoint_code)

cp_waypoint_mem:
  push rax
  push rcx
  mov rax,cp_waypoint_xyz
  mov ecx,[r8]
  mov [rax],ecx
  mov ecx,[r8+0x4]
  mov [rax+0x4],ecx
  mov ecx,[r8+0x8]
  mov [rax+0x8],ecx
  pop rcx
  pop rax

cp_waypoint_code:
  movss xmm0,[r8+0x4]
  jmp cp_waypoint_return

cp_waypoint_site:
  jmp cp_waypoint_mem
  nop 0x1
cp_waypoint_return:
registersymbol(cp_waypoint_site)

[DISABLE]
cp_waypoint_site:
  db F3 41 0F 10 40 04
unregistersymbol(cp_waypoint_site)
dealloc(cp_waypoint_mem)
