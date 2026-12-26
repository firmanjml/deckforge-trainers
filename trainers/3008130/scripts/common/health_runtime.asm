[ENABLE]
aobscanmodule(dlb_health_layout_guard,gamedll_ph_x64_rwdi.dll,48 83 C3 28 48 ?? ?? 48 83 C4 ?? 5B E9)
aobscanmodule(dlb_health_runtime_site,gamedll_ph_x64_rwdi.dll,F3 0F 11 89 ?? ?? 00 00 E8 ?? ?? ?? ?? 84 C0 0F 84 ?? ?? 00 00 ?? 8B ?? 08)
assert(dlb_health_runtime_site,F3 0F 11 89 ?? ?? 00 00)
alloc(dlb_health_runtime_mem,4096,dlb_health_runtime_site)
label(dlb_health_runtime_return)
label(dlb_health_runtime_saved)
label(dlb_health_runtime_original)
label(dlb_health_ptr)
label(dlb_health_enabled)

dlb_health_runtime_mem:
pushfq
  mov [dlb_health_ptr],rcx
  cmp dword ptr [dlb_health_enabled],1
  jne dlb_health_runtime_original
  mov dword ptr [rcx+0x2C],0x461C3C00
dlb_health_runtime_original:
  popfq
  readmem(dlb_health_runtime_site,8)
  jmp dlb_health_runtime_return

dlb_health_runtime_saved:
  readmem(dlb_health_runtime_site,8)

align 8
dlb_health_ptr:
  dq 0
dlb_health_enabled:
  dd 0

dlb_health_runtime_site:
  jmp dlb_health_runtime_mem
  nop 3
dlb_health_runtime_return:
registersymbol(dlb_health_runtime_site)
registersymbol(dlb_health_runtime_saved)
registersymbol(dlb_health_ptr)
registersymbol(dlb_health_enabled)

[DISABLE]
dlb_health_runtime_site:
  readmem(dlb_health_runtime_saved,8)
unregistersymbol(dlb_health_enabled)
unregistersymbol(dlb_health_ptr)
unregistersymbol(dlb_health_runtime_saved)
unregistersymbol(dlb_health_runtime_site)
dealloc(dlb_health_runtime_mem)
