[ENABLE]
aobscanmodule(dlb_stamina_runtime_site,gamedll_ph_x64_rwdi.dll,F3 0F 10 80 ?? ?? 00 00 0F 2F 47 10 0F 82 ?? ?? 00 00 ?? 8B ?? 08 ?? 81 ?? ?? ?? 00 00)
assert(dlb_stamina_runtime_site,F3 0F 10 80 ?? ?? 00 00)
alloc(dlb_stamina_runtime_mem,4096,dlb_stamina_runtime_site)
label(dlb_stamina_runtime_return)
label(dlb_stamina_runtime_saved)

dlb_stamina_runtime_mem:
mov dword ptr [rdi+0x10],0x461C3C00
  readmem(dlb_stamina_runtime_site,8)
  jmp dlb_stamina_runtime_return

dlb_stamina_runtime_saved:
  readmem(dlb_stamina_runtime_site,8)



dlb_stamina_runtime_site:
  jmp dlb_stamina_runtime_mem
  nop 3
dlb_stamina_runtime_return:
registersymbol(dlb_stamina_runtime_site)
registersymbol(dlb_stamina_runtime_saved)

[DISABLE]
dlb_stamina_runtime_site:
  readmem(dlb_stamina_runtime_saved,8)
unregistersymbol(dlb_stamina_runtime_saved)
unregistersymbol(dlb_stamina_runtime_site)
dealloc(dlb_stamina_runtime_mem)
