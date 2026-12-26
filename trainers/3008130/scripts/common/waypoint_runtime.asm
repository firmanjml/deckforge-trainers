[ENABLE]
aobscanmodule(dlb_waypoint_runtime_context,gamedll_ph_x64_rwdi.dll,FF 90 ?? ?? 00 00 F3 0F 10 40 04 F3 ?? 0F 5C ?? 24 ?? F3 0F 10)
aobscanregion(dlb_waypoint_runtime_site,dlb_waypoint_runtime_context+0x6,dlb_waypoint_runtime_context+0xA,F3 0F 10 40 04)
assert(dlb_waypoint_runtime_site,F3 0F 10 40 04)
alloc(dlb_waypoint_runtime_mem,4096,dlb_waypoint_runtime_site)
label(dlb_waypoint_runtime_return)
label(dlb_waypoint_runtime_saved)

dlb_waypoint_runtime_mem:
push rbx
  mov rbx,dlb_waypoint_location
  movss xmm0,[rax]
  movss [rbx],xmm0
  movss xmm0,[rax+4]
  movss [rbx+4],xmm0
  movss xmm0,[rax+8]
  movss [rbx+8],xmm0
  pop rbx
  movss xmm0,[rax+4]
  jmp dlb_waypoint_runtime_return

dlb_waypoint_runtime_saved:
  readmem(dlb_waypoint_runtime_site,5)



dlb_waypoint_runtime_site:
  jmp dlb_waypoint_runtime_mem
dlb_waypoint_runtime_return:
registersymbol(dlb_waypoint_runtime_site)
registersymbol(dlb_waypoint_runtime_saved)

[DISABLE]
dlb_waypoint_runtime_site:
  readmem(dlb_waypoint_runtime_saved,5)
unregistersymbol(dlb_waypoint_runtime_saved)
unregistersymbol(dlb_waypoint_runtime_site)
dealloc(dlb_waypoint_runtime_mem)
