[ENABLE]
aobscanmodule(dl1_waypoint_site,gamedll_x64_rwdi.dll,F3 0F 10 83 ?? ?? 00 00 ?? 8D ?? ?? F3 0F 10 ?? ?? ?? 00 00 F3 0F 11 ?? ?? F3 0F 10 ?? ?? ?? 00 00)
assert(dl1_waypoint_site,F3 0F 10 83 ?? ?? 00 00)
alloc(dl1_waypoint_mem,0x1000,dl1_waypoint_site)
label(dl1_waypoint_return)
label(dl1_waypoint_saved)

dl1_waypoint_mem:
  push rax
  push rcx
  push rdx
  db 48 8D 93 // lea rdx,[rbx+marker]
  readmem(dl1_waypoint_site+0x4,4)
  mov rax,dl1_waypoint_xyz
  mov rcx,[rdx]
  mov [rax],rcx
  mov ecx,[rdx+0x8]
  mov [rax+0x8],ecx
  pop rdx
  pop rcx
  pop rax
  readmem(dl1_waypoint_site,8)
  jmp dl1_waypoint_return

dl1_waypoint_saved:
  readmem(dl1_waypoint_site,8)

dl1_waypoint_site:
  jmp dl1_waypoint_mem
  nop 0x3
dl1_waypoint_return:

registersymbol(dl1_waypoint_site)
registersymbol(dl1_waypoint_saved)

[DISABLE]
dl1_waypoint_site:
  readmem(dl1_waypoint_saved,8)

unregistersymbol(dl1_waypoint_saved)
unregistersymbol(dl1_waypoint_site)
dealloc(dl1_waypoint_mem)
