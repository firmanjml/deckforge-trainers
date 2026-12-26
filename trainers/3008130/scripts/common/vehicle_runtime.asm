[ENABLE]
aobscanmodule(dlb_vehicle_runtime_context,gamedll_ph_x64_rwdi.dll,48 8B ?? ?? ?? 00 00 ?? 85 ?? 74 ?? 48 8B 09 48 8B 01 48 FF ?? ?? 0F 57 C0)
aobscanregion(dlb_vehicle_runtime_site,dlb_vehicle_runtime_context+0xC,dlb_vehicle_runtime_context+0x11,48 8B 09 48 8B 01)
assert(dlb_vehicle_runtime_site,48 8B 09 48 8B 01)
alloc(dlb_vehicle_runtime_mem,4096,dlb_vehicle_runtime_site)
label(dlb_vehicle_runtime_return)
label(dlb_vehicle_runtime_saved)
label(dlb_vehicle_health_ptr)

dlb_vehicle_runtime_mem:
mov rcx,[rcx]
  mov rax,[rcx]
  mov [dlb_vehicle_health_ptr],rcx
  jmp dlb_vehicle_runtime_return

dlb_vehicle_runtime_saved:
  readmem(dlb_vehicle_runtime_site,6)

align 8
dlb_vehicle_health_ptr:
  dq 0

dlb_vehicle_runtime_site:
  jmp dlb_vehicle_runtime_mem
  nop 1
dlb_vehicle_runtime_return:
registersymbol(dlb_vehicle_runtime_site)
registersymbol(dlb_vehicle_runtime_saved)
registersymbol(dlb_vehicle_health_ptr)

[DISABLE]
dlb_vehicle_runtime_site:
  readmem(dlb_vehicle_runtime_saved,6)
unregistersymbol(dlb_vehicle_health_ptr)
unregistersymbol(dlb_vehicle_runtime_saved)
unregistersymbol(dlb_vehicle_runtime_site)
dealloc(dlb_vehicle_runtime_mem)
