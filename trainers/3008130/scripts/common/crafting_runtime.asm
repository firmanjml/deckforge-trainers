[ENABLE]
aobscanmodule(dlb_crafting_runtime_site,gamedll_ph_x64_rwdi.dll,0F 49 C3 66 0F 6E C8 0F 5B C9 F3 0F 5E ?? F3 0F 2C ?? 81 ?? ?? ?? ?? ?? 74)
assert(dlb_crafting_runtime_site,0F 49 C3 66 0F 6E C8)
alloc(dlb_crafting_runtime_mem,4096,dlb_crafting_runtime_site)
label(dlb_crafting_runtime_return)
label(dlb_crafting_runtime_saved)

dlb_crafting_runtime_mem:
mov eax,#9999
  movd xmm1,eax
  jmp dlb_crafting_runtime_return

dlb_crafting_runtime_saved:
  readmem(dlb_crafting_runtime_site,7)



dlb_crafting_runtime_site:
  jmp dlb_crafting_runtime_mem
  nop 2
dlb_crafting_runtime_return:
registersymbol(dlb_crafting_runtime_site)
registersymbol(dlb_crafting_runtime_saved)

[DISABLE]
dlb_crafting_runtime_site:
  readmem(dlb_crafting_runtime_saved,7)
unregistersymbol(dlb_crafting_runtime_saved)
unregistersymbol(dlb_crafting_runtime_site)
dealloc(dlb_crafting_runtime_mem)
