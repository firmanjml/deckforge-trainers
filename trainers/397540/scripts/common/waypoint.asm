[ENABLE]
aobscanmodule(bl3_waypoint_site,Borderlands3.exe,F2 0F 10 07 F2 0F 11 86 ?? ?? 00 00 8B ?? 08 89)
assert(bl3_waypoint_site,F2 0F 10 07 F2 0F 11 86 ?? ?? 00 00)
alloc(bl3_waypoint_mem,0x1000,bl3_waypoint_site)
label(bl3_waypoint_return)
label(bl3_waypoint_saved)
label(bl3_waypoint_position)

bl3_waypoint_mem:
  push rbx
  db 48 8D 9E // lea rbx, [rsi] <s1>
  readmem(bl3_waypoint_site+0x8,2)
  db 00 00
  mov qword ptr [bl3_waypoint_position],rbx
  movsd xmm0,qword ptr [rdi]
  movsd qword ptr [rbx],xmm0
  pop rbx
  jmp bl3_waypoint_return

bl3_waypoint_saved:
  readmem(bl3_waypoint_site,12)

align 0x10
bl3_waypoint_position:
  dq 0

bl3_waypoint_site:
  jmp bl3_waypoint_mem
  nop 0x7
bl3_waypoint_return:

registersymbol(bl3_waypoint_site)
registersymbol(bl3_waypoint_saved)
registersymbol(bl3_waypoint_position)

[DISABLE]
bl3_waypoint_site:
  readmem(bl3_waypoint_saved,12)

unregistersymbol(bl3_waypoint_position)
unregistersymbol(bl3_waypoint_saved)
unregistersymbol(bl3_waypoint_site)
dealloc(bl3_waypoint_mem)
