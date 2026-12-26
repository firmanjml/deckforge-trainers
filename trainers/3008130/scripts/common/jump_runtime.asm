[ENABLE]
aobscanmodule(dlb_jump_runtime_site,gamedll_ph_x64_rwdi.dll,F3 0F 59 C6 F3 0F 58 F8 83 ?? FF 75 ?? 8B ?? ?? ?? ?? ?? 8B ?? 89)
assert(dlb_jump_runtime_site,F3 0F 59 C6 F3 0F 58 F8)
alloc(dlb_jump_runtime_mem,4096,dlb_jump_runtime_site)
label(dlb_jump_runtime_return)
label(dlb_jump_runtime_saved)
label(dlb_jump_runtime_done)
label(dlb_jump_height)

dlb_jump_runtime_mem:
pushfq
  cmp dword ptr [dlb_jump_height],0
  jle dlb_jump_runtime_done
  movss xmm0,[dlb_jump_height]
dlb_jump_runtime_done:
  popfq
  mulss xmm0,xmm6
  addss xmm7,xmm0
  jmp dlb_jump_runtime_return

dlb_jump_runtime_saved:
  readmem(dlb_jump_runtime_site,8)

align 4
dlb_jump_height:
  dd (float)0.0

dlb_jump_runtime_site:
  jmp dlb_jump_runtime_mem
  nop 3
dlb_jump_runtime_return:
registersymbol(dlb_jump_runtime_site)
registersymbol(dlb_jump_runtime_saved)
registersymbol(dlb_jump_height)

[DISABLE]
dlb_jump_runtime_site:
  readmem(dlb_jump_runtime_saved,8)
unregistersymbol(dlb_jump_height)
unregistersymbol(dlb_jump_runtime_saved)
unregistersymbol(dlb_jump_runtime_site)
dealloc(dlb_jump_runtime_mem)
