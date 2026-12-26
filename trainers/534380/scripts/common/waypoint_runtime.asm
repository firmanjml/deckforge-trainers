[ENABLE]
aobscanmodule(dl2_waypoint_runtime_scan,gamedll_ph_x64_rwdi.dll,FF 90 ?? ?? 00 00 F3 0F 10 40 08 F3 ?? 0F 5C ?? ?? ?? F3 0F 10)
aobscanregion(dl2_waypoint_runtime_site,dl2_waypoint_runtime_scan+0x6,dl2_waypoint_runtime_scan+0xA,F3 0F 10 40 08)
assert(dl2_waypoint_runtime_site,F3 0F 10 40 08)
alloc(dl2_waypoint_runtime_mem,4096,dl2_waypoint_runtime_site)
label(dl2_waypoint_runtime_saved)
label(dl2_waypoint_runtime_return)

dl2_waypoint_runtime_mem:
push rbx
  mov rbx,dl2_teleport_runtime_waypoint_location
  movss xmm0,[rax]
  movss [rbx],xmm0
  movss xmm0,[rax+4]
  movss [rbx+4],xmm0
  movss xmm0,[rax+8]
  movss [rbx+8],xmm0
  pop rbx
  readmem(dl2_waypoint_runtime_site,5)
  jmp dl2_waypoint_runtime_return

align 8

dl2_waypoint_runtime_saved:
  readmem(dl2_waypoint_runtime_site,5)

dl2_waypoint_runtime_site:
  jmp dl2_waypoint_runtime_mem
dl2_waypoint_runtime_return:

registersymbol(dl2_waypoint_runtime_site)
registersymbol(dl2_waypoint_runtime_saved)

[DISABLE]
dl2_waypoint_runtime_site:
  readmem(dl2_waypoint_runtime_saved,5)
unregistersymbol(dl2_waypoint_runtime_saved)
unregistersymbol(dl2_waypoint_runtime_site)
dealloc(dl2_waypoint_runtime_mem)
