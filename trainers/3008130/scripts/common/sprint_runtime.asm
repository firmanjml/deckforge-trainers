[ENABLE]
aobscanmodule(dlb_sprint_runtime_context,gamedll_ph_x64_rwdi.dll,FF ?? ?? ?? 00 00 F3 0F 10 05 ?? ?? ?? ?? F3 0F 59 80 ?? ?? 00 00 0F 2F)
aobscanregion(dlb_sprint_runtime_site,dlb_sprint_runtime_context+0xE,dlb_sprint_runtime_context+0x15,F3 0F 59 80 ?? ?? 00 00)
assert(dlb_sprint_runtime_site,F3 0F 59 80 ?? ?? 00 00)
alloc(dlb_sprint_runtime_mem,4096,dlb_sprint_runtime_site)
label(dlb_sprint_runtime_return)
label(dlb_sprint_runtime_saved)
label(dlb_sprint_runtime_reset)
label(dlb_sprint_runtime_done)
label(dlb_sprint_speed)
label(dlb_default_sprint)

dlb_sprint_runtime_mem:
pushfq
  push rdx
  mov edx,[dlb_sprint_runtime_saved+4]
  cmp dword ptr [dlb_sprint_speed],0
  js dlb_sprint_runtime_done
  je dlb_sprint_runtime_reset
  fld dword ptr [dlb_default_sprint]
  fmul dword ptr [dlb_sprint_speed]
  fstp dword ptr [rax+rdx]
  jmp dlb_sprint_runtime_done
dlb_sprint_runtime_reset:
  mov dword ptr [dlb_sprint_speed],-1
  fld dword ptr [dlb_default_sprint]
  fstp dword ptr [rax+rdx]
dlb_sprint_runtime_done:
  pop rdx
  popfq
  readmem(dlb_sprint_runtime_site,8)
  jmp dlb_sprint_runtime_return

dlb_sprint_runtime_saved:
  readmem(dlb_sprint_runtime_site,8)

align 4
dlb_sprint_speed:
  dd 0xFFFFFFFF // -1: leave the game value alone
dlb_default_sprint:
  dd (float)6.0

dlb_sprint_runtime_site:
  jmp dlb_sprint_runtime_mem
  nop 3
dlb_sprint_runtime_return:
registersymbol(dlb_sprint_runtime_site)
registersymbol(dlb_sprint_runtime_saved)
registersymbol(dlb_sprint_speed)

[DISABLE]
dlb_sprint_runtime_site:
  readmem(dlb_sprint_runtime_saved,8)
unregistersymbol(dlb_sprint_speed)
unregistersymbol(dlb_sprint_runtime_saved)
unregistersymbol(dlb_sprint_runtime_site)
dealloc(dlb_sprint_runtime_mem)
