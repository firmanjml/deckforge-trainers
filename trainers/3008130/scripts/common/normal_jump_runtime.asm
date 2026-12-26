[ENABLE]
aobscanmodule(dlb_normal_jump_runtime_site,gamedll_ph_x64_rwdi.dll,0F 28 F0 48 8D BB ?? ?? 00 00 EB ?? ?? 8D ?? ?? ?? 00 00 F3 0F 10)
assert(dlb_normal_jump_runtime_site,0F 28 F0 48 8D BB ?? ?? 00 00)
alloc(dlb_normal_jump_runtime_mem,4096,dlb_normal_jump_runtime_site)
label(dlb_normal_jump_runtime_return)
label(dlb_normal_jump_runtime_saved)
label(dlb_normal_jump_runtime_done)

dlb_normal_jump_runtime_mem:
pushfq
  cmp dword ptr [dlb_jump_height],0
  jle dlb_normal_jump_runtime_done
  movss xmm0,[dlb_jump_height]
dlb_normal_jump_runtime_done:
  popfq
  readmem(dlb_normal_jump_runtime_site,10)
  jmp dlb_normal_jump_runtime_return

dlb_normal_jump_runtime_saved:
  readmem(dlb_normal_jump_runtime_site,10)



dlb_normal_jump_runtime_site:
  jmp dlb_normal_jump_runtime_mem
  nop 5
dlb_normal_jump_runtime_return:
registersymbol(dlb_normal_jump_runtime_site)
registersymbol(dlb_normal_jump_runtime_saved)

[DISABLE]
dlb_normal_jump_runtime_site:
  readmem(dlb_normal_jump_runtime_saved,10)
unregistersymbol(dlb_normal_jump_runtime_saved)
unregistersymbol(dlb_normal_jump_runtime_site)
dealloc(dlb_normal_jump_runtime_mem)
