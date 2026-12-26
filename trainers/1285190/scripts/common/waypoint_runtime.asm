[ENABLE]
aobscanmodule(bl4_waypoint_hook_scan,Borderlands4.exe,0F 57 ?? 0F 10 89 ?? ?? 00 00 F2 0F 10 94 D1 ?? ?? 00 00 0F 29)
aobscanregion(bl4_waypoint_hook_site,bl4_waypoint_hook_scan+0xA,bl4_waypoint_hook_scan+0x12,F2 0F 10 94 D1 ?? ?? 00 00)
assert(bl4_waypoint_hook_site,F2 0F 10 94 D1 ?? ?? 00 00)
alloc(bl4_waypoint_hook_mem,0x1000,bl4_waypoint_hook_site)
label(bl4_waypoint_hook_return)
label(bl4_waypoint_hook_saved)
label(bl4_waypoint_hook_code)
label(bl4_waypoint_x)
label(bl4_waypoint_y)
label(bl4_waypoint_z)

bl4_waypoint_hook_mem:
  db F2 0F 10 94 D1 // movsd xmm2,[rcx+rdx*8+s1]
  readmem(bl4_waypoint_hook_scan+0xF,4)
  movups [bl4_waypoint_x],xmm1
  movsd [bl4_waypoint_z],xmm2

bl4_waypoint_hook_code:
  jmp bl4_waypoint_hook_return

align 0x10
bl4_waypoint_x:
  dq 0

bl4_waypoint_y:
  dq 0

bl4_waypoint_z:
  dq 0

bl4_waypoint_hook_saved:
  readmem(bl4_waypoint_hook_site,9)

bl4_waypoint_hook_site:
  jmp bl4_waypoint_hook_mem
  nop 0x4
bl4_waypoint_hook_return:
registersymbol(bl4_waypoint_hook_site)
registersymbol(bl4_waypoint_hook_saved)
registersymbol(bl4_waypoint_x)
registersymbol(bl4_waypoint_y)
registersymbol(bl4_waypoint_z)

[DISABLE]
bl4_waypoint_hook_site:
  readmem(bl4_waypoint_hook_saved,9)
unregistersymbol(bl4_waypoint_z)
unregistersymbol(bl4_waypoint_y)
unregistersymbol(bl4_waypoint_x)
unregistersymbol(bl4_waypoint_hook_saved)
unregistersymbol(bl4_waypoint_hook_site)
dealloc(bl4_waypoint_hook_mem)
