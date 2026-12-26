[ENABLE]
aobscanmodule(dlb_uv_runtime_site,gamedll_ph_x64_rwdi.dll,F3 0F 10 86 ?? ?? 00 00 F3 0F 5E 00 0F 2F ?? ?? ?? ?? ?? F3 0F 11 ?? ?? ?? 00 00)
assert(dlb_uv_runtime_site,F3 0F 10 86 ?? ?? 00 00)
alloc(dlb_uv_runtime_mem,4096,dlb_uv_runtime_site)
label(dlb_uv_runtime_return)
label(dlb_uv_runtime_saved)

dlb_uv_runtime_mem:
push rdx
  mov edx,[dlb_uv_runtime_saved+4]
  movss xmm0,[rax]
  movss [rsi+rdx],xmm0
  pop rdx
  jmp dlb_uv_runtime_return

dlb_uv_runtime_saved:
  readmem(dlb_uv_runtime_site,8)



dlb_uv_runtime_site:
  jmp dlb_uv_runtime_mem
  nop 3
dlb_uv_runtime_return:
registersymbol(dlb_uv_runtime_site)
registersymbol(dlb_uv_runtime_saved)

[DISABLE]
dlb_uv_runtime_site:
  readmem(dlb_uv_runtime_saved,8)
unregistersymbol(dlb_uv_runtime_saved)
unregistersymbol(dlb_uv_runtime_site)
dealloc(dlb_uv_runtime_mem)
